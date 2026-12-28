// https://drafts.fxtf.org/geometry/#domrectlist

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const DOMRect = @import("DOMRect.zig");
const GenericIterator = @import("../collections/iterator.zig").Entry;

const DOMRectList = @This();

_rects: []const *DOMRect,

pub fn registerTypes() []const type {
    return &.{ DOMRectList, Iterator };
}

/// Snapshot `rects`. Lifetime matches the other layout results: the frame.
pub fn fromSlice(rects: []const DOMRect, frame: *Frame) !*DOMRectList {
    const list = try frame.arena.alloc(*DOMRect, rects.len);
    for (rects, list) |rect, *out| {
        out.* = try frame._factory.create(rect);
    }
    return frame._factory.create(DOMRectList{ ._rects = list });
}

pub fn getLength(self: *const DOMRectList) u32 {
    return @intCast(self._rects.len);
}

pub fn item(self: *const DOMRectList, index: u32) ?*DOMRect {
    if (index >= self._rects.len) return null;
    return self._rects[index];
}

fn indexedGet(self: *DOMRectList, index: usize, _: *Frame) !*DOMRect {
    if (index >= self._rects.len) return error.NotHandled;
    return self._rects[index];
}

pub fn iterator(self: *DOMRectList, exec: *const js.Execution) !*Iterator {
    return Iterator.init(.{ .list = self }, exec);
}

pub const Iterator = GenericIterator(struct {
    list: *DOMRectList,
    index: u32 = 0,

    pub fn next(self: *@This(), _: *const js.Execution) ?*DOMRect {
        const rect = self.list.item(self.index) orelse return null;
        self.index += 1;
        return rect;
    }
}, null);

pub const JsApi = struct {
    pub const bridge = js.Bridge(DOMRectList);

    pub const Meta = struct {
        pub const name = "DOMRectList";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const length = bridge.accessor(DOMRectList.getLength, null, .{});
    pub const @"[]" = bridge.indexed(DOMRectList.indexedGet, getIndexes, .{ .null_as_undefined = true });
    pub const item = bridge.function(DOMRectList.item, .{});
    pub const symbol_iterator = bridge.iterator(DOMRectList.iterator, .{});

    fn getIndexes(self: *DOMRectList, frame: *Frame) !js.Array {
        const len = self.getLength();
        var arr = frame.js.local.?.newArray(len);
        for (0..len) |i| {
            _ = try arr.set(@intCast(i), i, .{});
        }
        return arr;
    }
};
