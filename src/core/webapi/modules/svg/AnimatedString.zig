const std = @import("std");
const String = @import("../../../../support/string.zig").String;

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const cache = @import("cache.zig");

const AnimatedString = @This();

_element: *Element,
_attr: []const u8,

pub fn of(element: *Element, comptime attribute: []const u8, frame: *Frame) !*AnimatedString {
    return cache.get(AnimatedString, element, attribute, .{ ._element = element, ._attr = attribute }, frame);
}

/// `href` falls back to the legacy `xlink:href` when it is the one present.
fn attributeName(self: *const AnimatedString) []const u8 {
    if (std.mem.eql(u8, self._attr, "href") and
        self._element.getAttributeSafe(comptime .wrap("href")) == null and
        self._element.getAttributeSafe(comptime .wrap("xlink:href")) != null)
    {
        return "xlink:href";
    }
    return self._attr;
}

pub fn getBaseVal(self: *const AnimatedString) []const u8 {
    return self._element.getAttributeSafe(String.wrap(self.attributeName())) orelse "";
}

pub fn setBaseVal(self: *AnimatedString, value: String, frame: *Frame) !void {
    try self._element.setAttribute(String.wrap(self.attributeName()), value, self._element.asNode().ownerFrame(frame));
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(AnimatedString);

    pub const Meta = struct {
        pub const name = "SVGAnimatedString";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const baseVal = bridge.accessor(AnimatedString.getBaseVal, AnimatedString.setBaseVal, .{});
    pub const animVal = bridge.accessor(AnimatedString.getBaseVal, null, .{});
};
