const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const CSSStyleSheet = @import("CSSStyleSheet.zig");

const StyleSheetList = @This();

_sheets: std.ArrayList(*CSSStyleSheet) = .empty,

pub fn init(frame: *Frame) !*StyleSheetList {
    return frame._factory.create(StyleSheetList{});
}

pub fn length(self: *const StyleSheetList) u32 {
    return @intCast(self._sheets.items.len);
}

pub fn item(self: *const StyleSheetList, index: usize) ?*CSSStyleSheet {
    if (index >= self._sheets.items.len) return null;
    return self._sheets.items[index];
}

/// Borrow the authoritative document-order sheet snapshot for the Stylo
/// bridge. The returned slice is valid while the list's backing storage is
/// unchanged; callers consume it synchronously.
pub fn items(self: *const StyleSheetList) []const *CSSStyleSheet {
    return self._sheets.items;
}

pub fn add(self: *StyleSheetList, sheet: *CSSStyleSheet, frame: *Frame) !void {
    // StyleSheetList and CSSStyleSheet live on the page factory (frame_arena).
    // Always grow the list with the same arena so re-nav / recycled arenas cannot
    // leave an ArrayList buffer allocated under a freed allocator.
    try self._sheets.append(frame.arena, sheet);
}

pub fn reset(self: *StyleSheetList) void {
    self._sheets.clearRetainingCapacity();
}

pub fn remove(self: *StyleSheetList, sheet: *CSSStyleSheet) void {
    for (self._sheets.items, 0..) |s, i| {
        if (s == sheet) {
            _ = self._sheets.orderedRemove(i);
            return;
        }
    }
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(StyleSheetList);

    pub const Meta = struct {
        pub const name = "StyleSheetList";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const length = bridge.accessor(StyleSheetList.length, null, .{});
    pub const item = bridge.function(StyleSheetList.item, .{ .length = 1 });
    pub const @"[]" = bridge.indexed(StyleSheetList.item, null, .{ .null_as_undefined = true });
};
