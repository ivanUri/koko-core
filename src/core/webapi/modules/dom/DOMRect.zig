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

const DOMRect = @This();

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

_x: f64,
_y: f64,
_width: f64,
_height: f64,
pub fn init(x: ?f64, y: ?f64, width: ?f64, height: ?f64, frame: *Frame) !*DOMRect {
    return frame._factory.create(DOMRect{
        ._x = x orelse 0,
        ._y = y orelse 0,
        ._width = width orelse 0,
        ._height = height orelse 0,
    });
}

const RectInit = struct { x: f64 = 0, y: f64 = 0, width: f64 = 0, height: f64 = 0 };

pub fn fromRect(rect_: ?RectInit, frame: *Frame) !*DOMRect {
    const rect = rect_ orelse RectInit{};
    return init(rect.x, rect.y, rect.width, rect.height, frame);
}

pub fn setX(self: *DOMRect, value: f64) void {
    self._x = value;
}
pub fn setY(self: *DOMRect, value: f64) void {
    self._y = value;
}
pub fn setWidth(self: *DOMRect, value: f64) void {
    self._width = value;
}
pub fn setHeight(self: *DOMRect, value: f64) void {
    self._height = value;
}

pub fn getX(self: *const DOMRect) f64 {
    return self._x;
}

pub fn getY(self: *const DOMRect) f64 {
    return self._y;
}

pub fn getWidth(self: *const DOMRect) f64 {
    return self._width;
}

pub fn getHeight(self: *const DOMRect) f64 {
    return self._height;
}

pub fn getTop(self: *const DOMRect) f64 {
    return if (self._height < 0) self._y + self._height else self._y;
}

pub fn getLeft(self: *const DOMRect) f64 {
    return if (self._width < 0) self._x + self._width else self._x;
}

pub fn getRight(self: *const DOMRect) f64 {
    return if (self._width < 0) self._x else self._x + self._width;
}

pub fn getBottom(self: *const DOMRect) f64 {
    return if (self._height < 0) self._y else self._y + self._height;
}

/// DOMRect inherits the platform serialization contract used by DOMRectReadOnly.
/// Geometry APIs such as getBoundingClientRect() return a DOMRect, and callers
/// may pass it through JSON serialization or explicitly call toJSON().
pub fn toJSON(self: *const DOMRect) struct {
    x: f64,
    y: f64,
    width: f64,
    height: f64,
    top: f64,
    right: f64,
    bottom: f64,
    left: f64,
} {
    return .{
        .x = self.getX(),
        .y = self.getY(),
        .width = self.getWidth(),
        .height = self.getHeight(),
        .top = self.getTop(),
        .right = self.getRight(),
        .bottom = self.getBottom(),
        .left = self.getLeft(),
    };
}

// Existing layout callers use snap at the geometry boundary. Preserve the
// computed double values instead of applying probe-specific f32 rounding.
pub fn snap(self: DOMRect) DOMRect {
    return self;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DOMRect);

    pub const Meta = struct {
        pub const name = "DOMRect";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(DOMRect.init, .{});
    pub const fromRect = bridge.function(DOMRect.fromRect, .{ .static = true });
    pub const x = bridge.accessor(DOMRect.getX, DOMRect.setX, .{});
    pub const y = bridge.accessor(DOMRect.getY, DOMRect.setY, .{});
    pub const width = bridge.accessor(DOMRect.getWidth, DOMRect.setWidth, .{});
    pub const height = bridge.accessor(DOMRect.getHeight, DOMRect.setHeight, .{});
    pub const top = bridge.accessor(DOMRect.getTop, null, .{});
    pub const right = bridge.accessor(DOMRect.getRight, null, .{});
    pub const bottom = bridge.accessor(DOMRect.getBottom, null, .{});
    pub const left = bridge.accessor(DOMRect.getLeft, null, .{});
    pub const toJSON = bridge.function(DOMRect.toJSON, .{});
};

test "DOMRect preserves doubles and signed dimensions" {
    const rect: DOMRect = .{ ._x = 123456789.123, ._y = 20.25, ._width = -0.125, ._height = -2.5 };
    try std.testing.expectEqual(rect._x, rect.getX());
    try std.testing.expectEqual(rect._y, rect.getY());
    try std.testing.expectEqual(rect._x - 0.125, rect.getLeft());
    try std.testing.expectEqual(rect._x, rect.getRight());
    try std.testing.expectEqual(@as(f64, 17.75), rect.getTop());
    try std.testing.expectEqual(rect._x, rect.snap().getX());
}
