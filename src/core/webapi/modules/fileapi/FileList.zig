const std = @import("std");

const js = @import("../../../js/js.zig");
const File = @import("File.zig");

const FileList = @This();

/// Files are owned by the page/session arena that created the File objects.
/// The list only keeps the ordered references; its backing storage is also
/// arena-owned and therefore has no independent release path.
_files: std.ArrayListUnmanaged(*File) = .empty,

pub fn getLength(self: *const FileList) u32 {
    return @intCast(self._files.items.len);
}

pub fn item(self: *const FileList, index: u32) ?*File {
    if (index >= self._files.items.len) return null;
    return self._files.items[index];
}

pub fn append(self: *FileList, allocator: std.mem.Allocator, file: *File) !void {
    try self._files.append(allocator, file);
}

pub fn remove(self: *FileList, file: *File) void {
    for (self._files.items, 0..) |entry, index| {
        if (entry == file) {
            _ = self._files.orderedRemove(index);
            return;
        }
    }
}

pub fn clear(self: *FileList) void {
    self._files.clearRetainingCapacity();
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(FileList);

    pub const Meta = struct {
        pub const name = "FileList";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        // Not empty_with_no_proto: lists are stored (input.files) and compared by
        // identity, so JS->Zig conversion must resolve the real instance.
    };

    pub const length = bridge.accessor(FileList.getLength, null, .{});
    pub const item = bridge.function(FileList.item, .{});
};
