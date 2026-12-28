// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

const SVGRect = @This();

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const DOMRectReadOnly = @import("DOMRectReadOnly.zig");
const Element = @import("Element.zig");
const geometry = @import("../svg/geometry.zig");
const values = @import("../svg/values.zig");

_proto: *DOMRectReadOnly,
/// Set when the rect is an element's `viewBox.baseVal`.
_element: ?*Element = null,

pub fn init(x: f64, y: f64, width: f64, height: f64, frame: *Frame) !*SVGRect {
    return frame._factory.svgRect(x, y, width, height);
}

pub fn getX(self: *const SVGRect) f64 {
    if (self.viewBox()) |box| return box.x;
    return self._proto.getX();
}

fn setX(self: *SVGRect, value: f64, frame: *Frame) !void {
    var box = self.viewBox() orelse {
        self._proto._x = value;
        return;
    };
    box.x = value;
    try self.writeViewBox(box, frame);
}

pub fn getY(self: *const SVGRect) f64 {
    if (self.viewBox()) |box| return box.y;
    return self._proto.getY();
}

fn setY(self: *SVGRect, value: f64, frame: *Frame) !void {
    var box = self.viewBox() orelse {
        self._proto._y = value;
        return;
    };
    box.y = value;
    try self.writeViewBox(box, frame);
}

pub fn getWidth(self: *const SVGRect) f64 {
    if (self.viewBox()) |box| return box.width;
    return self._proto.getWidth();
}

fn setWidth(self: *SVGRect, value: f64, frame: *Frame) !void {
    var box = self.viewBox() orelse {
        self._proto._width = value;
        return;
    };
    box.width = value;
    try self.writeViewBox(box, frame);
}

pub fn getHeight(self: *const SVGRect) f64 {
    if (self.viewBox()) |box| return box.height;
    return self._proto.getHeight();
}

fn setHeight(self: *SVGRect, value: f64, frame: *Frame) !void {
    var box = self.viewBox() orelse {
        self._proto._height = value;
        return;
    };
    box.height = value;
    try self.writeViewBox(box, frame);
}

fn viewBox(self: *const SVGRect) ?geometry.Box {
    const element = self._element orelse return null;
    return values.parseBox(values.attr(element, "viewBox") orelse return null);
}

fn writeViewBox(self: *SVGRect, box: geometry.Box, frame: *Frame) !void {
    const text = try std.fmt.allocPrint(frame.call_arena, "{d} {d} {d} {d}", .{ box.x, box.y, box.width, box.height });
    try values.setAttr(self._element.?, "viewBox", text, frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(SVGRect);

    pub const Meta = struct {
        pub const name = "SVGRect";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    // Chrome SVGRect.prototype only exposes x/y/width/height. CreepJS
    // reduceToObject reads Object.keys(instance.__proto__); extra DOMRect
    // edge getters on this prototype double-count geometry sums.
    pub const x = bridge.accessor(SVGRect.getX, SVGRect.setX, .{});
    pub const y = bridge.accessor(SVGRect.getY, SVGRect.setY, .{});
    pub const width = bridge.accessor(SVGRect.getWidth, SVGRect.setWidth, .{});
    pub const height = bridge.accessor(SVGRect.getHeight, SVGRect.setHeight, .{});
};
