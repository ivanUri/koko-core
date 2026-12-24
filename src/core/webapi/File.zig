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
const datetime = @import("../../support/datetime.zig");

const js = @import("../js/js.zig");
const Page = @import("../browser/Page.zig");
const Caller = js.Caller;
const TaggedOpaque = @import("../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../js/WebIDLAdapter.zig");
const generated = @import("../js/webidl_native.zig").generated.File;
const idl = @import("koko_idl");

const Blob = @import("Blob.zig");

const File = @This();

_proto: *Blob,
_name: []const u8,
_last_modified: i64,
_webkit_relative_path: []const u8 = "",

pub const InitOptions = struct {
    type: []const u8 = "",
    lastModified: ?f64 = null,
};

pub fn init(
    parts_: ?[]const js.Value,
    file_name: []const u8,
    opts_: ?InitOptions,
    page: *Page,
) !*File {
    const session = page.session;
    const arena = try session.getArena(.large, "File");
    errdefer session.releaseArena(arena);

    const opts: InitOptions = opts_ orelse .{};
    const mime = try Blob.validateMimeType(arena, opts.type, false);

    const data = blk: {
        if (parts_) |blob_parts| {
            var w: std.Io.Writer.Allocating = .init(arena);
            for (blob_parts) |js_val| {
                const part = try js_val.toStringSmart();
                try w.writer.writeAll(part);
            }
            break :blk w.written();
        }
        break :blk "";
    };

    const last_modified: i64 = if (opts.lastModified) |lm| @intFromFloat(lm) else @intCast(datetime.milliTimestamp(.clock));

    const self = try page.factory.blob(arena, File{
        ._proto = undefined,
        ._name = try arena.dupe(u8, file_name),
        ._last_modified = last_modified,
    });
    self._proto.adoptBytes(data, mime);
    return self;
}

pub fn getName(self: *const File) []const u8 {
    return self._name;
}

pub fn getLastModified(self: *const File) f64 {
    return @floatFromInt(self._last_modified);
}

pub fn getWebkitRelativePath(self: *const File) []const u8 {
    return self._webkit_relative_path;
}

pub fn getDataSlice(self: *const File) []const u8 {
    return self._proto.getSlice();
}

pub fn getDataType(self: *const File) []const u8 {
    return self._proto.getType();
}

pub fn adoptBlobBytes(self: *File, slice: []const u8, mime: []const u8) void {
    self._proto.adoptBytes(slice, mime);
}

pub fn asBlob(self: *const File) *Blob {
    return self._proto;
}

const InstanceState = struct {
    adapter: *WebIDLAdapter,
    instance: *File,
};

fn bindingFailure(local: *const js.Local, info: Caller.FunctionCallbackInfo, err: anyerror) void {
    Caller.handleWebIDLBindingError(local, err, info);
}

fn receiverValue(local: *const js.Local, info: Caller.FunctionCallbackInfo) idl.binding.Value {
    return WebIDLAdapter.toBindingValue(&.{ .local = local }, .{ .local = local, .handle = @ptrCast(info.getThis()) });
}

fn requireInstance(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!*InstanceState {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(File, receiver);
    return state;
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

fn nativeGetName(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    return stringResult(state.adapter.local, state.instance.getName(), .dom_string);
}

fn nativeGetLastModified(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    return .{ .kind = .long_long, .value = .{ .long_long = state.instance._last_modified } };
}

fn nativeGetWebkitRelativePath(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    return stringResult(state.adapter.local, state.instance.getWebkitRelativePath(), .usv_string);
}

fn getterCallback(comptime makeBinding: anytype, comptime nativeGetter: idl.binding.NativeGetter, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(File, &caller.local);
    const instance = TaggedOpaque.fromJS(*File, info.getThis()) catch {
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

fn nameGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_name, nativeGetName, handle);
}

fn lastModifiedGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_lastModified, nativeGetLastModified, handle);
}

fn webkitRelativePathGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_webkitRelativePath, nativeGetWebkitRelativePath, handle);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(File);

    pub const Meta = struct {
        pub const name = "File";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(File.init, .{});
    pub const name = js.bridge.Accessor{ .getter = nameGetter };
    pub const lastModified = js.bridge.Accessor{ .getter = lastModifiedGetter };
    pub const webkitRelativePath = js.bridge.Accessor{ .getter = webkitRelativePathGetter };
};

const testing = @import("../../testing/testing.zig");
test "WebApi: File" {
    try testing.htmlRunner("file.html", .{});
}
