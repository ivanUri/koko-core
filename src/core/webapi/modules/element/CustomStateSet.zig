// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
// https://html.spec.whatwg.org/multipage/custom-elements.html#customstateset
// The states are not matched by the :state() selector yet.
const std = @import("std");
const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const GenericIterator = @import("../collections/iterator.zig").Entry;

const CustomStateSet = @This();

pub fn registerTypes() []const type {
    return &.{ CustomStateSet, ValueIterator, EntryIterator };
}

_size: u32 = 0,
_items: std.ArrayList(?[]const u8) = .empty,
/// While an iterator is alive, deleted slots must keep their position.
_iterators: u32 = 0,

fn indexOf(self: *const CustomStateSet, value: []const u8) ?usize {
    for (self._items.items, 0..) |item_, i| {
        const item = item_ orelse continue;
        if (std.mem.eql(u8, item, value)) return i;
    }
    return null;
}

fn compact(self: *CustomStateSet) void {
    var len: usize = 0;
    for (self._items.items) |item| {
        if (item == null) continue;
        self._items.items[len] = item;
        len += 1;
    }
    self._items.shrinkRetainingCapacity(len);
}

pub fn getSize(self: *const CustomStateSet) u32 {
    return self._size;
}

pub fn has(self: *const CustomStateSet, value: []const u8) bool {
    return self.indexOf(value) != null;
}

pub fn add(self: *CustomStateSet, value: []const u8, frame: *Frame) !*CustomStateSet {
    if (self.indexOf(value) != null) return self;
    if (self._iterators == 0 and self._items.items.len > self._size) self.compact();
    try self._items.append(frame.arena, try frame.arena.dupe(u8, value));
    self._size += 1;
    return self;
}

pub fn delete(self: *CustomStateSet, value: []const u8) bool {
    const index = self.indexOf(value) orelse return false;
    self._items.items[index] = null;
    self._size -= 1;
    return true;
}

pub fn clear(self: *CustomStateSet) void {
    @memset(self._items.items, null);
    self._size = 0;
}

pub fn values(self: *CustomStateSet, exec: *const js.Execution) !*ValueIterator {
    return ValueIterator.init(.{ .set = self }, exec);
}

pub fn entries(self: *CustomStateSet, exec: *const js.Execution) !*EntryIterator {
    return EntryIterator.init(.{ .set = self }, exec);
}

pub fn forEach(self: *CustomStateSet, callback_: js.Function, this_: ?js.Object, exec: *const js.Execution) !void {
    const callback = if (this_) |this| try callback_.withThis(this) else callback_;

    var iterator = Iterator{ .set = self };
    self._iterators += 1;
    defer self._iterators -= 1;

    while (iterator.next(exec)) |entry| {
        var caught: js.TryCatch.Caught = undefined;
        // As for Set.prototype.forEach, a throwing callback stops the walk.
        callback.tryCall(void, .{ entry.@"0", entry.@"1", self }, &caught) catch return error.JsException;
    }
}

pub const Iterator = struct {
    index: u32 = 0,
    done: bool = false,
    set: *CustomStateSet,

    pub const Entry = struct { []const u8, []const u8 };

    pub fn next(self: *Iterator, _: *const js.Execution) ?Iterator.Entry {
        if (self.done) return null;
        const items = self.set._items.items;
        while (self.index < items.len) {
            const index = self.index;
            self.index += 1;
            if (items[index]) |value| return .{ value, value };
        }
        // As for a Set iterator, once exhausted it stays exhausted.
        self.done = true;
        return null;
    }

    pub fn acquireRef(self: *Iterator) void {
        self.set._iterators += 1;
    }

    pub fn releaseRef(self: *Iterator, _: *Page) void {
        self.set._iterators -= 1;
    }
};

pub const ValueIterator = GenericIterator(Iterator, "0");
pub const EntryIterator = GenericIterator(Iterator, null);

pub const JsApi = struct {
    pub const bridge = js.Bridge(CustomStateSet);
    pub const Meta = struct {
        pub const name = "CustomStateSet";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const size = bridge.accessor(CustomStateSet.getSize, null, .{});
    pub const has = bridge.function(CustomStateSet.has, .{});
    pub const add = bridge.function(CustomStateSet.add, .{});
    pub const delete = bridge.function(CustomStateSet.delete, .{});
    pub const clear = bridge.function(CustomStateSet.clear, .{});
    pub const keys = bridge.function(CustomStateSet.values, .{});
    pub const values = bridge.function(CustomStateSet.values, .{});
    pub const entries = bridge.function(CustomStateSet.entries, .{});
    pub const forEach = bridge.function(CustomStateSet.forEach, .{});
    pub const symbol_iterator = bridge.iterator(CustomStateSet.values, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: ported interfaces" {
    try testing.htmlRunner("regression/ported_interfaces.html", .{});
}
