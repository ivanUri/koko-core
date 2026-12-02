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
const js = @import("../js/js.zig");
const Frame = @import("../browser/Frame.zig");

_x: f64,
_y: f64,
_width: f64,
_height: f64,
/// CreepJS emoji pattern sum uses layout f64, not f32-quantized dims.
_emoji_dims: bool = false,
_explicit_rect: bool = false,

/// Match Chrome DOMRect float32 serialization (CreepJS strict math checks).
pub fn quantizeCoord(v: f64) f64 {
    return @floatCast(@as(f32, @floatCast(v)));
}

pub fn init(x: f64, y: f64, width: f64, height: f64, frame: *Frame) !*DOMRect {
    return frame._factory.create(DOMRect{
        ._x = x,
        ._y = y,
        ._width = width,
        ._height = height,
    });
}

const RectInit = struct { x: f64 = 0, y: f64 = 0, width: f64 = 0, height: f64 = 0 };

pub fn fromRect(rect_: ?RectInit, frame: *Frame) !*DOMRect {
    const rect = rect_ orelse RectInit{};
    const result = try init(rect.x, rect.y, rect.width, rect.height, frame);
    result._explicit_rect = true;
    return result;
}

pub fn setX(self: *DOMRect, value: f64) void {
    self._x = value;
    self._explicit_rect = true;
}
pub fn setY(self: *DOMRect, value: f64) void {
    self._y = value;
    self._explicit_rect = true;
}
pub fn setWidth(self: *DOMRect, value: f64) void {
    self._width = value;
    self._explicit_rect = true;
}
pub fn setHeight(self: *DOMRect, value: f64) void {
    self._height = value;
    self._explicit_rect = true;
}

pub fn getX(self: *const DOMRect) f64 {
    if (self._explicit_rect) return self._x;
    return self.getLeft();
}

pub fn getY(self: *const DOMRect) f64 {
    if (self._explicit_rect) return self._y;
    return self.getTop();
}

pub fn getWidth(self: *const DOMRect) f64 {
    if (self._explicit_rect) return self._width;
    if (self._emoji_dims) return self._width;
    return quantizeCoord(self._width);
}

pub fn getHeight(self: *const DOMRect) f64 {
    if (self._explicit_rect) return self._height;
    if (self._emoji_dims) return self._height;
    return quantizeCoord(self._height);
}

pub fn getTop(self: *const DOMRect) f64 {
    if (self._explicit_rect) return if (self._height < 0) self._y + self._height else self._y;
    if (self._height < 0) return quantizeCoord(self._y + self._height);
    return quantizeCoord(self._y);
}

pub fn getLeft(self: *const DOMRect) f64 {
    if (self._explicit_rect) return if (self._width < 0) self._x + self._width else self._x;
    if (self._width < 0) return quantizeCoord(self._x + self._width);
    return quantizeCoord(self._x);
}

/// Derive right/bottom from left/top + width/height so CreepJS
/// `right - left == width` holds exactly in JS (no float drift).
pub fn getRight(self: *const DOMRect) f64 {
    if (self._explicit_rect) return if (self._width < 0) self._x else self._x + self._width;
    return self.getLeft() + self.getWidth();
}

pub fn getBottom(self: *const DOMRect) f64 {
    if (self._explicit_rect) return if (self._height < 0) self._y else self._y + self._height;
    return self.getTop() + self.getHeight();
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

pub fn snap(self: DOMRect) DOMRect {
    return .{
        ._x = quantizeCoord(self._x),
        ._y = quantizeCoord(self._y),
        ._width = quantizeCoord(self._width),
        ._height = quantizeCoord(self._height),
    };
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
