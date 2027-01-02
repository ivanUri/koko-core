// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const assert = @import("../../../../support/assert.zig").assert;

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Form = @import("../element/html/Form.zig");
const Element = @import("../dom/Element.zig");
const Blob = @import("../fileapi/Blob.zig");
const File = @import("../fileapi/File.zig");
const KeyValueList = @import("../dom/KeyValueList.zig");
const TaggedOpaque = @import("../../../js/TaggedOpaque.zig");

const log = @import("../../../../support/log.zig");
const String = @import("../../../../support/string.zig").String;
const Execution = js.Execution;
const Allocator = std.mem.Allocator;

const Mime = @import("../../../browser/Mime.zig");

const FormData = @This();

_arena: Allocator,
_entries: std.ArrayList(Entry),

pub const Entry = struct {
    name: String,
    value: Value,

    const Value = union(enum) {
        file: FileValue,
        string: String,

        /// The string form used by URL encoding: a file is sent as its name.
        fn asString(self: *const Value) []const u8 {
            return switch (self.*) {
                .string => |*s| s.str(),
                .file => |f| f.file.getName(),
            };
        }

        fn toJs(self: *const Value, local: *const js.Local) !js.Value {
            return switch (self.*) {
                .string => |*s| local.zigValueToJs(s.str(), .{}),
                .file => |f| f.handle.local(local),
            };
        }
    };
};

/// The persisted wrapper keeps the File alive for as long as the entry exists.
const FileValue = struct {
    file: *File,
    handle: js.Value.Global,

    fn init(file: *File, exec: *const Execution) !FileValue {
        const value = try exec.context.local.?.zigValueToJs(file, .{});
        return .{ .file = file, .handle = try value.persist() };
    }
};

pub fn fromUrlEncodedBody(body: []const u8, exec: *const Execution) !*FormData {
    const list = try KeyValueList.fromUrlEncodedString(exec.arena, body, exec.buf, .{});
    const form_data = try exec._factory.create(FormData{
        ._arena = exec.arena,
        ._entries = .empty,
    });
    try form_data._entries.ensureTotalCapacity(exec.arena, list.len());
    for (list.items()) |entry| {
        try form_data.appendText(entry.name.str(), entry.value.str());
    }
    return form_data;
}

fn isUrlEncodedContentType(content_type: []const u8) bool {
    const mime = Mime.parse(content_type) catch return false;
    return mime.isApplicationXWwwFormUrlencoded();
}

const multipart_type = "multipart/form-data";

/// Whether `Body.formData()` can parse a body of this type.
pub fn isFormContentType(content_type: []const u8) bool {
    if (isUrlEncodedContentType(content_type)) return true;
    return multipartBoundary(content_type) != null;
}

pub fn fromBody(body: []const u8, content_type: []const u8, exec: *const Execution) !*FormData {
    if (multipartBoundary(content_type)) |boundary| return fromMultipartBody(body, boundary, exec);
    return fromUrlEncodedBody(body, exec);
}

fn multipartBoundary(content_type: []const u8) ?[]const u8 {
    const trimmed = std.mem.trim(u8, content_type, " \t");
    if (!std.ascii.startsWithIgnoreCase(trimmed, multipart_type)) return null;
    var params = std.mem.splitScalar(u8, trimmed[multipart_type.len..], ';');
    while (params.next()) |raw| {
        const param = std.mem.trim(u8, raw, " \t");
        if (!std.ascii.startsWithIgnoreCase(param, "boundary=")) continue;
        const value = std.mem.trim(u8, param["boundary=".len..], "\"");
        return if (value.len == 0 or value.len > 200) null else value;
    }
    return null;
}

const Part = struct {
    name: []const u8,
    filename: ?[]const u8,
    content_type: []const u8,
    data: []const u8,
};

const MultipartReader = struct {
    body: []const u8,
    /// "\r\n--boundary"
    delimiter: []const u8,
    pos: usize,

    fn init(body: []const u8, delimiter: []const u8) error{TypeError}!MultipartReader {
        const first = std.mem.indexOf(u8, body, delimiter[2..]) orelse return error.TypeError;
        return .{ .body = body, .delimiter = delimiter, .pos = first + delimiter.len - 2 };
    }

    fn next(self: *MultipartReader) error{TypeError}!?Part {
        const rest = self.body[self.pos..];
        if (std.mem.startsWith(u8, rest, "--")) return null;
        if (!std.mem.startsWith(u8, rest, "\r\n")) return error.TypeError;
        const headers_end = std.mem.indexOf(u8, rest, "\r\n\r\n") orelse return error.TypeError;
        const data_start = headers_end + 4;
        const data_len = std.mem.indexOf(u8, rest[data_start..], self.delimiter) orelse return error.TypeError;

        var name: ?[]const u8 = null;
        var filename: ?[]const u8 = null;
        var content_type: []const u8 = "text/plain";
        var lines = std.mem.splitSequence(u8, rest[2..@max(headers_end, 2)], "\r\n");
        while (lines.next()) |line| {
            const colon = std.mem.indexOfScalar(u8, line, ':') orelse continue;
            const value = std.mem.trim(u8, line[colon + 1 ..], " \t");
            if (std.ascii.eqlIgnoreCase(line[0..colon], "content-type")) {
                content_type = value;
            } else if (std.ascii.eqlIgnoreCase(line[0..colon], "content-disposition")) {
                name = dispositionParam(value, "; name=\"");
                filename = dispositionParam(value, "; filename=\"");
            }
        }
        self.pos += data_start + data_len + self.delimiter.len;
        return .{
            .name = name orelse return error.TypeError,
            .filename = filename,
            .content_type = content_type,
            .data = rest[data_start..][0..data_len],
        };
    }

    fn dispositionParam(value: []const u8, key: []const u8) ?[]const u8 {
        const at = std.ascii.findIgnoreCase(value, key) orelse return null;
        const start = at + key.len;
        const end = std.mem.indexOfScalarPos(u8, value, start, '"') orelse return null;
        return value[start..end];
    }
};

/// Reverses writeMultipartName's escaping of quotes and line breaks.
fn unescapeName(arena: Allocator, name: []const u8) ![]const u8 {
    var out = try std.ArrayList(u8).initCapacity(arena, name.len);
    var i: usize = 0;
    while (i < name.len) {
        const escaped: ?u8 = if (i + 3 > name.len) null else if (std.mem.eql(u8, name[i..][0..3], "%22")) '"' else if (std.mem.eql(u8, name[i..][0..3], "%0D")) '\r' else if (std.mem.eql(u8, name[i..][0..3], "%0A")) '\n' else null;
        out.appendAssumeCapacity(escaped orelse name[i]);
        i += if (escaped == null) 1 else 3;
    }
    return out.items;
}

fn fromMultipartBody(body: []const u8, boundary: []const u8, exec: *const Execution) !*FormData {
    const delimiter = try std.fmt.allocPrint(exec.call_arena, "\r\n--{s}", .{boundary});
    var reader = try MultipartReader.init(body, delimiter);
    const self = try exec._factory.create(FormData{
        ._arena = exec.arena,
        ._entries = .empty,
    });
    while (try reader.next()) |part| {
        const name = try unescapeName(exec.call_arena, part.name);
        const filename = part.filename orelse {
            try self.appendText(name, part.data);
            continue;
        };
        const file = try File.initFromBytes(part.data, try unescapeName(exec.call_arena, filename), part.content_type, null, exec.context.page);
        try self.appendFile(name, file, exec);
    }
    return self;
}

fn appendFile(self: *FormData, name: []const u8, file: *File, exec: *const Execution) !void {
    try self._entries.append(self._arena, .{
        .name = try String.init(self._arena, name, .{}),
        .value = .{ .file = try FileValue.init(file, exec) },
    });
}

/// A Blob or renamed File becomes a new File, as the entry-creation steps say.
fn fileFromJs(value: js.Value, filename: ?[]const u8, exec: *const Execution) !?*File {
    if (!value.isObject()) return null;
    const handle: *const js.v8.Object = @ptrCast(value.toObject().handle);
    const page = exec.context.page;
    if (TaggedOpaque.fromJS(*File, handle) catch null) |file| {
        const name = filename orelse return file;
        return try File.initFromBytes(file.getDataSlice(), name, file.getDataType(), file._last_modified, page);
    }
    if (TaggedOpaque.fromJS(*Blob, handle) catch null) |blob| {
        return try File.initFromBytes(blob.getSlice(), filename orelse "blob", blob.getType(), null, page);
    }
    return null;
}

pub fn init(form_: ?*Form, submitter: ?*Element, exec: *const Execution) !*FormData {
    const form = form_ orelse {
        return try exec._factory.create(FormData{
            ._arena = exec.arena,
            ._entries = .empty,
        });
    };

    const frame = switch (exec.context.global) {
        .frame => |f| f,
        .worker => {
            assert(false, "FormData worker form", .{});
            unreachable;
        },
    };

    const form_data = try exec._factory.create(FormData{
        ._arena = exec.arena,
        ._entries = try collectForm(frame.arena, form, submitter, frame),
    });

    const form_data_event = try (@import("../event/FormDataEvent.zig")).initTrusted(
        comptime .wrap("formdata"),
        .{ .bubbles = true, .cancelable = false, .formData = form_data },
        frame,
    );
    try frame._event_manager.dispatch(form.asNode().asEventTarget(), form_data_event.asEvent());

    return form_data;
}

pub fn get(self: *const FormData, name: String, exec: *const Execution) !?js.Value {
    for (self._entries.items) |*entry| {
        if (entry.name.eql(name)) {
            return try entry.value.toJs(exec.context.local.?);
        }
    }
    return null;
}

pub fn getAll(self: *const FormData, name: String, exec: *const Execution) ![]const js.Value {
    var arr: std.ArrayList(js.Value) = .empty;
    for (self._entries.items) |*entry| {
        if (entry.name.eql(name)) {
            try arr.append(exec.call_arena, try entry.value.toJs(exec.context.local.?));
        }
    }
    return arr.items;
}

pub fn has(self: *const FormData, name: String) bool {
    for (self._entries.items) |*entry| {
        if (entry.name.eql(name)) {
            return true;
        }
    }
    return false;
}

/// Replaces the first entry of `name` in place and removes the others.
pub fn set(self: *FormData, name: String, value: js.Value, filename: ?[]const u8, exec: *const Execution) !void {
    const index = for (self._entries.items, 0..) |*entry, i| {
        if (entry.name.eql(name)) break i;
    } else self._entries.items.len;

    try self.append(name.str(), value, filename, exec);
    if (index == self._entries.items.len - 1) return;

    const replacement = self._entries.pop().?;
    self._entries.items[index] = replacement;
    var i = index + 1;
    while (i < self._entries.items.len) {
        if (self._entries.items[i].name.eql(name)) {
            _ = self._entries.orderedRemove(i);
        } else i += 1;
    }
}

pub fn append(self: *FormData, name: []const u8, value: js.Value, filename: ?[]const u8, exec: *const Execution) !void {
    if (try fileFromJs(value, filename, exec)) |file| {
        return self.appendFile(name, file, exec);
    }
    return self.appendText(name, try value.toStringSmart());
}

fn appendText(self: *FormData, name: []const u8, value: []const u8) !void {
    try self._entries.append(self._arena, .{
        .name = try String.init(self._arena, name, .{}),
        .value = .{ .string = try String.init(self._arena, value, .{}) },
    });
}

pub fn delete(self: *FormData, name: String) void {
    self.deleteByName(name);
}

fn deleteByName(self: *FormData, name: String) void {
    var i: usize = 0;
    while (i < self._entries.items.len) {
        if (self._entries.items[i].name.eql(name)) {
            _ = self._entries.orderedRemove(i);
            continue;
        }
        i += 1;
    }
}

pub fn keys(self: *FormData, exec: *const js.Execution) !*KeyIterator {
    return KeyIterator.init(.{ .fd = self, .list = self }, exec);
}

pub fn values(self: *FormData, exec: *const js.Execution) !*ValueIterator {
    return ValueIterator.init(.{ .fd = self, .list = self }, exec);
}

pub fn entries(self: *FormData, exec: *const js.Execution) !*EntryIterator {
    return EntryIterator.init(.{ .fd = self, .list = self }, exec);
}

pub fn forEach(self: *FormData, cb_: js.Function, js_this_: ?js.Object, exec: *const Execution) !void {
    const cb = if (js_this_) |js_this| try cb_.withThis(js_this) else cb_;

    for (self._entries.items) |*entry| {
        cb.call(void, .{ try entry.value.toJs(exec.context.local.?), entry.name.str(), self }) catch |err| {
            // this is a non-JS error
            log.warn(.js, "FormData.forEach", .{ .err = err });
        };
    }
}

pub const EncType = union(enum) {
    urlencode,
    // Boundary delimiter; caller owns the bytes (must outlive the write).
    formdata: []const u8,
};

pub const WriteOpts = struct {
    encoding: EncType = .urlencode,
    charset: []const u8 = "UTF-8",
    allocator: ?std.mem.Allocator = null,
};

pub fn write(self: *const FormData, opts: WriteOpts, writer: *std.Io.Writer) !void {
    switch (opts.encoding) {
        .urlencode => return self.urlEncode(opts, writer),
        .formdata => |boundary| return self.multipartEncode(boundary, writer),
    }
}

fn urlEncode(self: *const FormData, opts: WriteOpts, writer: *std.Io.Writer) !void {
    const items = self._entries.items;
    if (items.len == 0) return;

    try urlEncodeEntry(&items[0], opts, writer);
    for (items[1..]) |*entry| {
        try writer.writeByte('&');
        try urlEncodeEntry(entry, opts, writer);
    }
}

fn urlEncodeEntry(entry: *const Entry, opts: WriteOpts, writer: *std.Io.Writer) !void {
    try KeyValueList.urlEncodeFormValue(entry.name.str(), opts.allocator, opts.charset, writer);
    try writer.writeByte('=');
    try KeyValueList.urlEncodeFormValue(entry.value.asString(), opts.allocator, opts.charset, writer);
}

fn multipartEncode(self: *const FormData, boundary: []const u8, writer: *std.Io.Writer) !void {
    for (self._entries.items) |*entry| {
        try multipartEncodeEntry(entry, boundary, writer);
    }
    try writer.print("--{s}--\r\n", .{boundary});
}

fn multipartEncodeEntry(entry: *const Entry, boundary: []const u8, writer: *std.Io.Writer) !void {
    try writer.print("--{s}\r\n", .{boundary});
    const value_ptr = &entry.value;
    switch (value_ptr.*) {
        .string => |*s| {
            try writer.writeAll("Content-Disposition: form-data; name=\"");
            try writeMultipartName(writer, entry.name.str());
            try writer.writeAll("\"\r\n\r\n");
            try writer.writeAll(s.str());
            try writer.writeAll("\r\n");
        },
        .file => |f| try writeMultipartFilePart(
            writer,
            entry.name.str(),
            f.file.getName(),
            f.file.getDataType(),
            f.file.getDataSlice(),
        ),
    }
}

fn writeMultipartFilePart(
    writer: *std.Io.Writer,
    name: []const u8,
    filename: []const u8,
    content_type: []const u8,
    data: []const u8,
) !void {
    try writer.writeAll("Content-Disposition: form-data; name=\"");
    try writeMultipartName(writer, name);
    try writer.writeAll("\"; filename=\"");
    try writeMultipartName(writer, filename);
    try writer.writeAll("\"\r\nContent-Type: ");
    try writer.writeAll(if (content_type.len == 0) "application/octet-stream" else content_type);
    try writer.writeAll("\r\n\r\n");
    try writer.writeAll(data);
    try writer.writeAll("\r\n");
}

// Per RFC 7578 §4.2, Content-Disposition names are quoted-string form;
// CR/LF/" must be escaped.
fn writeMultipartName(writer: *std.Io.Writer, name: []const u8) !void {
    for (name) |c| {
        switch (c) {
            '"' => try writer.writeAll("%22"),
            '\r' => try writer.writeAll("%0D"),
            '\n' => try writer.writeAll("%0A"),
            else => try writer.writeByte(c),
        }
    }
}

// Used by URLSearchParams to ingest a FormData; file entries collapse via Value.asString.
pub fn toKeyValueList(self: *const FormData, arena: Allocator) !KeyValueList {
    var list: KeyValueList = .empty;
    try list.ensureTotalCapacity(arena, self._entries.items.len);
    for (self._entries.items) |*entry| {
        try list.appendAssumeCapacity(arena, entry.name.str(), entry.value.asString());
    }
    return list;
}

pub const Iterator = struct {
    index: u32 = 0,
    fd: *FormData,

    // See KeyValueList.Iterator.list — required by the GenericIterator wrapper.
    list: *anyopaque,

    pub const Entry = struct { []const u8, js.Value };

    pub fn next(self: *Iterator, exec: *const Execution) !?Iterator.Entry {
        const index = self.index;
        const items = self.fd._entries.items;
        if (index >= items.len) {
            return null;
        }
        self.index = index + 1;

        const e = &items[index];
        return .{ e.name.str(), try e.value.toJs(exec.context.local.?) };
    }
};

const GenericIterator = @import("../collections/iterator.zig").Entry;
pub const KeyIterator = GenericIterator(Iterator, "0");
pub const ValueIterator = GenericIterator(Iterator, "1");
pub const EntryIterator = GenericIterator(Iterator, null);

pub fn registerTypes() []const type {
    return &.{
        FormData,
        KeyIterator,
        ValueIterator,
        EntryIterator,
    };
}

fn collectForm(arena: Allocator, form_: ?*Form, submitter_: ?*Element, frame: *Frame) !std.ArrayList(Entry) {
    var list: std.ArrayList(Entry) = .empty;
    const form = form_ orelse return list;

    var elements = try form.getElements(frame);
    var it = try elements.iterator();
    while (it.next()) |element| {
        if (element.isDisabled()) {
            continue;
        }

        // Handle image submitters first - they can submit without a name
        if (element.is(Form.Input)) |input| {
            if (input._input_type == .image) {
                const submitter = submitter_ orelse continue;
                if (submitter != element) {
                    continue;
                }

                const name = element.getAttributeSafe(comptime .wrap("name"));
                const x_key = if (name) |n| try std.fmt.allocPrint(arena, "{s}.x", .{n}) else "x";
                const y_key = if (name) |n| try std.fmt.allocPrint(arena, "{s}.y", .{n}) else "y";
                try appendString(&list, arena, x_key, "0");
                try appendString(&list, arena, y_key, "0");
                continue;
            }
        }

        const name = element.getAttributeSafe(comptime .wrap("name")) orelse continue;
        if (element.is(Element.Html.Custom)) |custom| {
            const internals = custom._internals orelse continue;
            if (internals._value) |submitted| try appendString(&list, arena, name, submitted);
            continue;
        }
        const value = blk: {
            if (element.is(Form.Input)) |input| {
                const input_type = input._input_type;
                if (input_type == .checkbox or input_type == .radio) {
                    if (!input.getChecked()) {
                        continue;
                    }
                }
                if (input_type == .submit) {
                    const submitter = submitter_ orelse continue;
                    if (submitter != element) {
                        continue;
                    }
                }
                break :blk input.getValue();
            }

            if (element.is(Form.Select)) |select| {
                if (select.getMultiple() == false) {
                    // Per the HTML spec, a single-select with no selectedness
                    // candidate (zero options or every option disabled)
                    // contributes no entry. Otherwise emit the candidate's
                    // value.
                    const opt = select.effectiveOption() orelse continue;
                    break :blk opt.getValue(frame);
                }

                var options = try select.getSelectedOptions(frame);
                while (options.next()) |option| {
                    try appendString(&list, arena, name, option.as(Form.Select.Option).getValue(frame));
                }
                continue;
            }

            if (element.is(Form.TextArea)) |textarea| {
                break :blk textarea.getValue();
            }

            if (submitter_) |submitter| {
                if (submitter == element) {
                    // The form iterator only yields form controls. If we're here
                    // all other control types have been handled. So the cast is safe.
                    break :blk element.as(Form.Button).getValue();
                }
            }
            continue;
        };
        try appendString(&list, arena, name, value);
    }
    return list;
}

fn appendString(list: *std.ArrayList(Entry), arena: Allocator, name: []const u8, value: []const u8) !void {
    try list.append(arena, .{
        .name = try String.init(arena, name, .{}),
        .value = .{ .string = try String.init(arena, value, .{}) },
    });
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(FormData);

    pub const Meta = struct {
        pub const name = "FormData";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(FormData.init, .{});
    pub const has = bridge.function(FormData.has, .{});
    pub const get = bridge.function(FormData.get, .{});
    pub const set = bridge.function(FormData.set, .{});
    pub const append = bridge.function(FormData.append, .{});
    pub const getAll = bridge.function(FormData.getAll, .{});
    pub const delete = bridge.function(FormData.delete, .{});
    pub const keys = bridge.function(FormData.keys, .{});
    pub const values = bridge.function(FormData.values, .{});
    pub const entries = bridge.function(FormData.entries, .{});
    pub const symbol_iterator = bridge.iterator(FormData.entries, .{});
    pub const forEach = bridge.function(FormData.forEach, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: FormData" {
    try testing.htmlRunner("net/form_data.html", .{});
}

test "FormData: multipart write" {
    const allocator = testing.arena_allocator;

    var fd = FormData{
        ._arena = allocator,
        ._entries = .empty,
    };
    try fd.appendText("name", "John");
    try fd.appendText("note", "two\r\nlines");

    var buf = std.Io.Writer.Allocating.init(allocator);
    try fd.write(.{
        .encoding = .{ .formdata = "BOUNDARY" },
        .allocator = allocator,
    }, &buf.writer);

    try testing.expectString(
        "--BOUNDARY\r\n" ++
            "Content-Disposition: form-data; name=\"name\"\r\n\r\n" ++
            "John\r\n" ++
            "--BOUNDARY\r\n" ++
            "Content-Disposition: form-data; name=\"note\"\r\n\r\n" ++
            "two\r\nlines\r\n" ++
            "--BOUNDARY--\r\n",
        buf.written(),
    );
}

test "FormData: multipart escapes name CR/LF/quote" {
    const allocator = testing.arena_allocator;

    var fd = FormData{
        ._arena = allocator,
        ._entries = .empty,
    };
    try fd.appendText("a\"b\r\nc", "v");

    var buf = std.Io.Writer.Allocating.init(allocator);
    try fd.write(.{
        .encoding = .{ .formdata = "B" },
        .allocator = allocator,
    }, &buf.writer);

    try testing.expectString(
        "--B\r\n" ++
            "Content-Disposition: form-data; name=\"a%22b%0D%0Ac\"\r\n\r\n" ++
            "v\r\n" ++
            "--B--\r\n",
        buf.written(),
    );
}

test "FormData: multipart empty body" {
    const allocator = testing.arena_allocator;

    var fd = FormData{
        ._arena = allocator,
        ._entries = .empty,
    };

    var buf = std.Io.Writer.Allocating.init(allocator);
    try fd.write(.{
        .encoding = .{ .formdata = "B" },
        .allocator = allocator,
    }, &buf.writer);

    try testing.expectString("--B--\r\n", buf.written());
}

test "FormData: multipart writes file payload and metadata" {
    const allocator = testing.arena_allocator;

    var buf = std.Io.Writer.Allocating.init(allocator);
    try writeMultipartFilePart(&buf.writer, "upload", "a\"b.txt", "text/plain", "abc");

    try testing.expectString(
        "Content-Disposition: form-data; name=\"upload\"; filename=\"a%22b.txt\"\r\n" ++
            "Content-Type: text/plain\r\n\r\nabc\r\n",
        buf.written(),
    );
}
