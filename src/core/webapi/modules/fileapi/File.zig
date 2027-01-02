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
const datetime = @import("../../../../support/datetime.zig");

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const IdlHost = @import("../../../js/WebIDLHost.zig");
const generated = @import("../../../js/webidl_native.zig").generated.File;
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
    parts_: ?js.WebIDLSequence.Argument(js.Value),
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
            for (blob_parts.values) |js_val| {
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

/// A File owning a copy of `bytes`, for entries built by the engine.
pub fn initFromBytes(
    bytes: []const u8,
    file_name: []const u8,
    content_type: []const u8,
    last_modified: ?i64,
    page: *Page,
) !*File {
    const session = page.session;
    const arena = try session.getArena(.large, "File");
    errdefer session.releaseArena(arena);

    const mime = try Blob.validateMimeType(arena, content_type, false);
    const data = try arena.dupe(u8, bytes);
    const self = try page.factory.blob(arena, File{
        ._proto = undefined,
        ._name = try arena.dupe(u8, file_name),
        ._last_modified = last_modified orelse @intCast(datetime.milliTimestamp(.clock)),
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

fn nativeGetName(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try IdlHost.require(File, userdata, receiver);
    return IdlHost.string(state.adapter.local, state.instance.getName(), .dom_string);
}

fn nativeGetLastModified(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try IdlHost.require(File, userdata, receiver);
    return .{ .kind = .long_long, .value = .{ .long_long = state.instance._last_modified } };
}

fn nativeGetWebkitRelativePath(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try IdlHost.require(File, userdata, receiver);
    return IdlHost.string(state.adapter.local, state.instance.getWebkitRelativePath(), .usv_string);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(File);

    pub const Meta = struct {
        pub const name = "File";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(File.init, .{ .length = 2 });
    pub const name = js.bridge.Accessor{ .getter = IdlHost.getter(File, generated.make_name, nativeGetName) };
    pub const lastModified = js.bridge.Accessor{ .getter = IdlHost.getter(File, generated.make_lastModified, nativeGetLastModified) };
    pub const webkitRelativePath = js.bridge.Accessor{ .getter = IdlHost.getter(File, generated.make_webkitRelativePath, nativeGetWebkitRelativePath) };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: File" {
    try testing.htmlRunner("file.html", .{});
}
