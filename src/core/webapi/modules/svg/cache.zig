// SVG DOM objects are stable per element and attribute: `rect.x === rect.x`.

const std = @import("std");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");

pub const Key = struct {
    element: *Element,
    type_id: usize,
    attribute: usize,
};

pub const Lookup = std.AutoHashMapUnmanaged(Key, *anyopaque);

/// The `T` cached for `(element, attribute)`, created from `value` on first use.
/// Lives as long as the frame.
pub fn get(comptime T: type, element: *Element, comptime attribute: []const u8, value: T, frame: *Frame) !*T {
    const key: Key = .{
        .element = element,
        .type_id = @intFromPtr(@typeName(T).ptr),
        .attribute = @intFromPtr(attribute.ptr),
    };
    if (frame._svg_values.get(key)) |existing| return @ptrCast(@alignCast(existing));
    const created = try frame._factory.create(value);
    try frame._svg_values.put(frame.arena, key, created);
    return created;
}
