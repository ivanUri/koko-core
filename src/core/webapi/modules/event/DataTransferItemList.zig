//
// Adapted for Koko architecture.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Page = @import("../../../browser/Page.zig");

const File = @import("../fileapi/File.zig");
const DataTransfer = @import("DataTransfer.zig");
const DataTransferItem = @import("DataTransferItem.zig");

const DataTransferItemList = @This();

_data_transfer: *DataTransfer,

pub fn deinit(_: *DataTransferItemList, _: *Page) void {}

pub fn getLength(self: *const DataTransferItemList) u32 {
    return @intCast(self._data_transfer._items.items.len);
}

pub fn getAtIndex(self: *const DataTransferItemList, index: u32) ?*DataTransferItem {
    if (index >= self._data_transfer._items.items.len) return null;
    return self._data_transfer._items.items[index];
}

pub fn add(
    self: *DataTransferItemList,
    data: js.Value,
    type_: ?[]const u8,
    frame: *Frame,
) !?*DataTransferItem {
    const transfer = self._data_transfer;

    if (type_) |type_name| {
        const normalized_type = try DataTransfer.normalizeFormat(transfer._arena, type_name);
        for (transfer._items.items) |existing| {
            if (existing._kind == .string and
                std.ascii.eqlIgnoreCase(existing._type, normalized_type))
            {
                return error.NotSupportedError;
            }
        }

        const value = try data.toStringSlice();
        const item = try transfer._arena.create(DataTransferItem);
        item.* = .{
            ._kind = .string,
            ._type = normalized_type,
            ._payload = .{ .string = try transfer._arena.dupe(u8, value) },
            ._data_transfer = transfer,
        };
        try transfer._items.append(transfer._arena, item);
        _ = frame;
        return item;
    }

    const file = data.toZig(*File) catch return error.TypeError;
    const item = try transfer._arena.create(DataTransferItem);
    item.* = .{
        ._kind = .file,
        ._type = file.getDataType(),
        ._payload = .{ .file = file },
        ._data_transfer = transfer,
    };
    try transfer._files.append(transfer._arena, file);
    errdefer transfer._files.remove(file);
    try transfer._items.append(transfer._arena, item);
    _ = frame;
    return item;
}

pub fn remove(self: *DataTransferItemList, index: u32) void {
    if (index >= self._data_transfer._items.items.len) return;
    const item = self._data_transfer._items.items[index];
    _ = self._data_transfer._items.orderedRemove(index);
    if (item._kind == .file) self._data_transfer._files.remove(item._payload.file);
}

pub fn clear(self: *DataTransferItemList) void {
    self._data_transfer._items.clearRetainingCapacity();
    self._data_transfer._files.clear();
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DataTransferItemList);

    pub const Meta = struct {
        pub const name = "DataTransferItemList";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const length = bridge.accessor(DataTransferItemList.getLength, null, .{});
    pub const @"[int]" = bridge.indexed(DataTransferItemList.getAtIndex, null, .{ .null_as_undefined = true });
    pub const add = bridge.function(DataTransferItemList.add, .{});
    pub const remove = bridge.function(DataTransferItemList.remove, .{});
    pub const clear = bridge.function(DataTransferItemList.clear, .{});
};
