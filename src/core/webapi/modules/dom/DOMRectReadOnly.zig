// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

const DOMRectReadOnly = @This();

const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const DOMRect = @import("DOMRect.zig");

_x: f64,
_y: f64,
_width: f64,
_height: f64,

pub fn init(x: ?f64, y: ?f64, width: ?f64, height: ?f64, exec: *const Execution) !*DOMRectReadOnly {
    return exec._factory.create(DOMRectReadOnly{
        ._x = x orelse 0,
        ._y = y orelse 0,
        ._width = width orelse 0,
        ._height = height orelse 0,
    });
}

pub fn fromDomRect(rect: DOMRect, exec: *const Execution) !*DOMRectReadOnly {
    return init(rect._x, rect._y, rect._width, rect._height, exec);
}

const RectInit = struct { x: f64 = 0, y: f64 = 0, width: f64 = 0, height: f64 = 0 };

pub fn fromRect(rect_: ?RectInit, exec: *const Execution) !*DOMRectReadOnly {
    const rect = rect_ orelse RectInit{};
    return init(rect.x, rect.y, rect.width, rect.height, exec);
}

pub fn getX(self: *const DOMRectReadOnly) f64 {
    return self._x;
}

pub fn getY(self: *const DOMRectReadOnly) f64 {
    return self._y;
}

pub fn getWidth(self: *const DOMRectReadOnly) f64 {
    return self._width;
}

pub fn getHeight(self: *const DOMRectReadOnly) f64 {
    return self._height;
}

pub fn getTop(self: *const DOMRectReadOnly) f64 {
    return if (self._height < 0) self._y + self._height else self._y;
}

pub fn getLeft(self: *const DOMRectReadOnly) f64 {
    return if (self._width < 0) self._x + self._width else self._x;
}

pub fn getRight(self: *const DOMRectReadOnly) f64 {
    return if (self._width < 0) self._x else self._x + self._width;
}

pub fn getBottom(self: *const DOMRectReadOnly) f64 {
    return if (self._height < 0) self._y else self._y + self._height;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DOMRectReadOnly);

    pub const Meta = struct {
        pub const name = "DOMRectReadOnly";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(DOMRectReadOnly.init, .{});
    pub const fromRect = bridge.function(DOMRectReadOnly.fromRect, .{ .static = true });
    pub const x = bridge.accessor(DOMRectReadOnly.getX, null, .{});
    pub const y = bridge.accessor(DOMRectReadOnly.getY, null, .{});
    pub const width = bridge.accessor(DOMRectReadOnly.getWidth, null, .{});
    pub const height = bridge.accessor(DOMRectReadOnly.getHeight, null, .{});
    pub const top = bridge.accessor(DOMRectReadOnly.getTop, null, .{});
    pub const right = bridge.accessor(DOMRectReadOnly.getRight, null, .{});
    pub const bottom = bridge.accessor(DOMRectReadOnly.getBottom, null, .{});
    pub const left = bridge.accessor(DOMRectReadOnly.getLeft, null, .{});
    pub const toJSON = bridge.function(DOMRectReadOnly.toJSON, .{});
};

pub fn toJSON(self: *const DOMRectReadOnly) struct {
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
