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
const idl = @import("koko_idl");
const RC = @import("../../support/rc.zig").RC;

const js = @import("../js/js.zig");
const Caller = js.Caller;
const TaggedOpaque = @import("../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../js/WebIDLAdapter.zig");
const generated = @import("../js/webidl_native.zig").generated.Blob;
const Page = @import("../browser/Page.zig");

const Mime = @import("../browser/Mime.zig");

const Writer = std.Io.Writer;
const Execution = js.Execution;
const Allocator = std.mem.Allocator;

/// https://w3c.github.io/FileAPI/#blob-section
/// https://developer.mozilla.org/en-US/docs/Web/API/Blob
const Blob = @This();

pub const _prototype_root = true;

_type: Type,
_rc: RC(u32),

_arena: Allocator,

/// Immutable slice of blob.
/// Note that another blob may hold a pointer/slice to this,
/// so its better to leave the deallocation of it to arena allocator.
_slice: []const u8,
/// MIME attached to blob. Can be an empty string.
_mime: []const u8,

pub const Type = union(enum) {
    generic,
    file: *@import("File.zig"),
};

const InitOptions = struct {
    /// MIME type.
    type: []const u8 = "",
    /// How to handle line endings (CR and LF).
    /// `transparent` means do nothing, `native` expects CRLF (\r\n) on Windows.
    endings: []const u8 = "transparent",
};

/// Creates a new Blob from JS values with optional MIME validation.
/// This is the JS Constructor
pub fn init(parts_: ?[]const js.Value, opts_: ?InitOptions, page: *Page) !*Blob {
    const session = page.session;
    const arena = try session.getArena(.large, "Blob");
    errdefer session.releaseArena(arena);

    const opts: InitOptions = opts_ orelse .{};
    const mime = try validateMimeType(arena, opts.type, false);

    const data = blk: {
        if (parts_) |blob_parts| {
            const use_native_endings = std.mem.eql(u8, opts.endings, "native");
            var w: Writer.Allocating = .init(arena);
            for (blob_parts) |js_val| {
                const part = try js_val.toStringSmart();
                try writePartWithEndings(part, use_native_endings, &w.writer);
            }
            break :blk w.written();
        }

        break :blk "";
    };

    const self = try arena.create(Blob);
    self.* = .{
        ._rc = .{},
        ._arena = arena,
        ._type = .generic,
        ._slice = data,
        ._mime = mime,
    };
    return self;
}

/// Creates a new Blob from raw byte slices (for internal Zig use).
pub fn initFromBytes(data: []const u8, content_type: []const u8, validate_mime: bool, page: *Page) !*Blob {
    const arena = try page.getArena(.large, "Blob");
    errdefer page.releaseArena(arena);

    const mime = try validateMimeType(arena, content_type, validate_mime);

    const self = try arena.create(Blob);
    self.* = .{
        ._rc = .{},
        ._arena = arena,
        ._type = .generic,
        ._slice = try arena.dupe(u8, data),
        ._mime = mime,
    };
    return self;
}

/// Validates and normalizes MIME type according to spec.
pub fn validateMimeType(arena: Allocator, mime_type: []const u8, full_validation: bool) ![]const u8 {
    if (mime_type.len == 0) {
        return "";
    }

    const buf = try arena.dupe(u8, mime_type);

    if (full_validation) {
        // Full MIME parsing per MIME sniff spec (for Content-Type headers)
        _ = Mime.parse(buf) catch return "";
    } else {
        // Simple validation per FileAPI spec (for Blob constructor):
        // - If any char is outside U+0020-U+007E, return empty string
        // - Otherwise lowercase
        for (mime_type) |c| {
            if (c < 0x20 or c > 0x7E) {
                return "";
            }
        }
        _ = std.ascii.lowerString(buf, buf);
    }

    return buf;
}

pub fn deinit(self: *Blob, page: *Page) void {
    page.releaseArena(self._arena);
}

pub fn releaseRef(self: *Blob, page: *Page) void {
    self._rc.release(self, page);
}

pub fn acquireRef(self: *Blob) void {
    self._rc.acquire();
}

const largest_vector = @max(std.simd.suggestVectorLength(u8) orelse 1, 8);
/// Array of possible vector sizes for the current arch in decrementing order.
/// We may move this to some file for SIMD helpers in the future.
const vector_sizes = blk: {
    // Required for length calculation.
    var n: usize = largest_vector;
    var total: usize = 0;
    while (n != 2) : (n /= 2) total += 1;
    // Populate an array with vector sizes.
    n = largest_vector;
    var i: usize = 0;
    var items: [total]usize = undefined;
    while (n != 2) : (n /= 2) {
        defer i += 1;
        items[i] = n;
    }

    break :blk items;
};

/// Writes a single part with optional line ending normalization.
fn writePartWithEndings(part: []const u8, use_native_endings: bool, writer: *Writer) !void {
    // Transparent - no conversion needed.
    if (!use_native_endings) {
        try writer.writeAll(part);
        return;
    }

    // TODO: Windows support.

    // Linux & Unix.
    // Both Firefox and Chrome implement it as such:
    // CRLF => LF
    // CR   => LF
    // So even though CR is not followed by LF, it gets replaced.
    //
    // I believe this is because such scenario is possible:
    // ```
    // let parts = [ "the quick\r", "\nbrown fox" ];
    // ```
    // In the example, one should have to check the part before in order to
    // understand that CRLF is being presented in the final buffer.
    // So they took a simpler approach, here's what given blob parts produce:
    // ```
    // "the quick\n\nbrown fox"
    // ```
    var end: usize = 0;

    inline for (vector_sizes) |vector_len| {
        const Vec = @Vector(vector_len, u8);

        while (end + vector_len <= part.len) : (end += vector_len) {
            const cr: Vec = @splat('\r');
            // Load chunk as vectors.
            const data = part[end..][0..vector_len];
            const chunk: Vec = data.*;
            // Look for CR.
            const match = chunk == cr;

            // Create a bitset out of match vector.
            const bitset = std.bit_set.IntegerBitSet(vector_len){
                .mask = @bitCast(@intFromBool(match)),
            };

            var iter = bitset.iterator(.{});
            var relative_start: usize = 0;
            while (iter.next()) |index| {
                _ = try writer.writeVec(&.{ data[relative_start..index], "\n" });

                if (index + 1 != data.len and data[index + 1] == '\n') {
                    relative_start = index + 2;
                } else {
                    relative_start = index + 1;
                }
            }

            _ = try writer.writeVec(&.{data[relative_start..]});
        }
    }

    // Scalar scan fallback.
    var relative_start: usize = end;
    while (end < part.len) {
        if (part[end] == '\r') {
            _ = try writer.writeVec(&.{ part[relative_start..end], "\n" });

            // Part ends with CR. We need to remember this for next part.
            if (end + 1 == part.len) {
                return;
            }

            // If next char is LF, skip it too.
            if (part[end + 1] == '\n') {
                relative_start = end + 2;
            } else {
                relative_start = end + 1;
            }
        }

        end += 1;
    }

    // Write the remaining. We get this in such situations:
    // `the quick brown\rfox`
    // `the quick brown\r\nfox`
    try writer.writeAll(part[relative_start..end]);
}

/// Returns a Promise that resolves with the contents of the blob
/// as binary data contained in an ArrayBuffer.
pub fn arrayBuffer(self: *const Blob, exec: *Execution) !js.Promise {
    return exec.context.local.?.resolvePromise(js.ArrayBuffer{ .values = self._slice });
}

const ReadableStream = @import("streams/ReadableStream.zig");
/// Returns a ReadableStream which upon reading returns the data
/// contained within the Blob.
pub fn stream(self: *const Blob, exec: *Execution) !*ReadableStream {
    return ReadableStream.initWithData(self._slice, exec);
}

/// Returns a Promise that resolves with a string containing
/// the contents of the blob, interpreted as UTF-8.
// Decode using the same WHATWG encoding backend as TextDecoder. The
// current Blob stream implementation buffers one chunk; enqueue makes an
// owned copy so the reader survives releasing the Blob or decoder.
pub fn textStream(self: *const Blob, exec: *Execution) !*ReadableStream {
    const page = switch (exec.context.global) {
        .frame => |frame| frame._page,
        .worker => |worker| worker._worker._frame._page,
    };
    const decoder = try @import("encoding/TextDecoder.zig").init("utf-8", null, page);
    defer decoder.deinit(page);
    const text_data = try decoder.decode(self._slice, null);
    const stream_value = try ReadableStream.init(null, null, exec);
    if (text_data.len != 0) try stream_value._controller.enqueue(.{ .string = text_data });
    try stream_value._controller.close();
    return stream_value;
}

pub fn text(self: *const Blob, exec: *Execution) !js.Promise {
    return exec.context.local.?.resolvePromise(self._slice);
}

/// Extension to Blob; works on Firefox and Safari.
/// https://developer.mozilla.org/en-US/docs/Web/API/Blob/bytes
/// Returns a Promise that resolves with a Uint8Array containing
/// the contents of the blob as an array of bytes.
pub fn bytes(self: *const Blob, exec: *Execution) !js.Promise {
    return exec.context.local.?.resolvePromise(js.TypedArray(u8){ .values = self._slice });
}

/// Returns a new Blob object which contains data
/// from a subset of the blob on which it's called.
pub fn slice(
    self: *const Blob,
    start_: ?i64,
    end_: ?i64,
    content_type_: ?[]const u8,
    page: *Page,
) !*Blob {
    const data = self._slice;

    const start = blk: {
        const requested_start = start_ orelse break :blk 0;
        if (requested_start < 0) {
            break :blk data.len - @as(usize, @intCast(@min(@as(u64, data.len), @abs(requested_start))));
        }
        break :blk @as(usize, @intCast(@min(@as(u64, data.len), @as(u64, @intCast(requested_start)))));
    };

    const end: usize = blk: {
        const requested_end = end_ orelse break :blk data.len;
        if (requested_end < 0) {
            break :blk @max(start, data.len - @as(usize, @intCast(@min(@as(u64, data.len), @abs(requested_end)))));
        }

        break :blk @max(start, @as(usize, @intCast(@min(@as(u64, data.len), @as(u64, @intCast(requested_end))))));
    };

    return Blob.initFromBytes(data[start..end], content_type_ orelse "", false, page);
}

/// Returns the size of the Blob in bytes.
pub fn getSize(self: *const Blob) usize {
    return self._slice.len;
}

/// Returns the type of Blob; likely a MIME type, yet anything can be given.
pub fn getType(self: *const Blob) []const u8 {
    return self._mime;
}

pub fn getSlice(self: *const Blob) []const u8 {
    return self._slice;
}

pub fn adoptBytes(self: *Blob, data: []const u8, mime: []const u8) void {
    self._slice = data;
    self._mime = mime;
}

const InstanceState = struct {
    adapter: *WebIDLAdapter,
    instance: *Blob,
};

fn bindingArguments(local: *const js.Local, info: Caller.FunctionCallbackInfo) ![]idl.binding.Value {
    const arguments = try local.call_arena.alloc(idl.binding.Value, info.length());
    for (arguments, 0..) |*argument, index| {
        argument.* = WebIDLAdapter.toBindingValue(&.{ .local = local }, info.getArg(@intCast(index), local));
    }
    return arguments;
}

fn bindingFailure(local: *const js.Local, info: Caller.FunctionCallbackInfo, err: anyerror) void {
    Caller.handleWebIDLBindingError(local, err, info);
}

fn receiverValue(local: *const js.Local, info: Caller.FunctionCallbackInfo) idl.binding.Value {
    return WebIDLAdapter.toBindingValue(&.{ .local = local }, .{ .local = local, .handle = @ptrCast(info.getThis()) });
}

fn utf8ToUtf16(local: *const js.Local, utf8_bytes: []const u8) idl.binding.Error![]u16 {
    var count: usize = 0;
    var index: usize = 0;
    while (index < utf8_bytes.len) {
        const length = std.unicode.utf8ByteSequenceLength(utf8_bytes[index]) catch return error.TypeError;
        if (index + length > utf8_bytes.len) return error.TypeError;
        const codepoint = std.unicode.utf8Decode(utf8_bytes[index .. index + length]) catch return error.TypeError;
        count += if (codepoint > 0xffff) 2 else 1;
        index += length;
    }
    const units = local.call_arena.alloc(u16, count) catch return error.OutOfMemory;
    var out: usize = 0;
    index = 0;
    while (index < utf8_bytes.len) {
        const length = std.unicode.utf8ByteSequenceLength(utf8_bytes[index]) catch return error.TypeError;
        const codepoint = std.unicode.utf8Decode(utf8_bytes[index .. index + length]) catch return error.TypeError;
        if (codepoint <= 0xffff) {
            units[out] = @intCast(codepoint);
            out += 1;
        } else {
            const scalar = codepoint - 0x10000;
            units[out] = @intCast(0xd800 + (scalar >> 10));
            units[out + 1] = @intCast(0xdc00 + (scalar & 0x3ff));
            out += 2;
        }
        index += length;
    }
    return units;
}

fn stringResult(local: *const js.Local, value: []const u8, kind: idl.binding.ConversionKind) idl.binding.Error!idl.binding.NativeValue {
    const units = try utf8ToUtf16(local, value);
    return .{ .kind = kind, .value = if (kind == .dom_string) .{ .dom_string = units } else .{ .usv_string = units } };
}

fn requireInstance(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!*InstanceState {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(Blob, receiver);
    return state;
}

fn nativeGetSize(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    return .{ .kind = .unsigned_long_long, .value = .{ .unsigned_long_long = @intCast(state.instance.getSize()) } };
}

fn nativeGetType(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    return stringResult(state.adapter.local, state.instance.getType(), .dom_string);
}

fn nativeSlice(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    if (arguments.len != 3) return error.TypeError;

    const start = switch (arguments[0].value) {
        .long_long => |value| value,
        else => return error.TypeError,
    };
    const end = if (arguments[1].presence == .omitted or (arguments[1].source != null and state.adapter.fromBindingValue(arguments[1].source.?).isUndefined()))
        null
    else switch (arguments[1].value) {
        .long_long => |value| @as(?i64, value),
        else => return error.TypeError,
    };
    const content_type = switch (arguments[2].value) {
        .dom_string => |value| idl.strings.utf16ToUtf8(state.adapter.local.call_arena, value, .utf8) catch |err| return WebIDLAdapter.conversionFailure(err),
        else => return error.TypeError,
    };
    const instance = state.instance.slice(start, end, content_type, state.adapter.local.ctx.page) catch |err| return WebIDLAdapter.conversionFailure(err);
    const object = state.adapter.local.mapZigInstanceToJs(null, instance) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = state.adapter.toBindingValue(object.toValue()) } } };
}

fn getterCallback(comptime makeBinding: anytype, comptime nativeGetter: idl.binding.NativeGetter, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(Blob, &caller.local);
    const instance = TaggedOpaque.fromJS(*Blob, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const host = adapter.host();
    const binding = makeBinding(&host, @ptrCast(&state), caller.local.call_arena, nativeGetter, null);
    const result = binding.getAttribute(receiverValue(&caller.local, info)) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn sizeGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_size, nativeGetSize, handle);
}

fn typeGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_type, nativeGetType, handle);
}

fn sliceCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(Blob, &caller.local);
    const instance = TaggedOpaque.fromJS(*Blob, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const host = adapter.host();
    const binding = generated.make_slice(&host, @ptrCast(&state), caller.local.call_arena, nativeSlice);
    const arguments = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const result = binding.invokeMethod(receiverValue(&caller.local, info), arguments) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Blob);

    pub const Meta = struct {
        pub const name = "Blob";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(Blob.init, .{});
    pub const text = bridge.function(Blob.text, .{});
    pub const textStream = bridge.function(Blob.textStream, .{});
    pub const bytes = bridge.function(Blob.bytes, .{});
    pub const slice = js.bridge.Function{ .static = false, .arity = 3, .func = sliceCallback };
    pub const size = js.bridge.Accessor{ .getter = sizeGetter };
    pub const @"type" = js.bridge.Accessor{ .getter = typeGetter };
    pub const stream = bridge.function(Blob.stream, .{});
    pub const arrayBuffer = bridge.function(Blob.arrayBuffer, .{});
};

const testing = @import("../../testing/testing.zig");
test "WebApi: Blob" {
    try testing.htmlRunner("blob.html", .{});
}

test "WebApi: Blob WebIDL clamp conversion" {
    try testing.htmlRunner("regression/blob_webidl_integer.html", .{});
}

test "WebApi: Blob generated metadata bindings" {
    try testing.htmlRunner("regression/blob_file_generated_binding.html", .{});
}
