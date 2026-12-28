// https://svgwg.org/svg2-draft/struct.html#InterfaceSVGSVGElement

const std = @import("std");

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

const Element = @import("../../dom/Element.zig");
const TreeWalker = @import("../../dom/TreeWalker.zig");
const DOMRect = @import("../../dom/DOMRect.zig");
const DOMMatrix = @import("../../dom/DOMMatrix.zig");
const Matrix = @import("../../dom/DOMMatrixReadOnly.zig");
const Number = @import("../../svg/Number.zig");
const values = @import("../../svg/values.zig");

const Graphics = @import("Graphics.zig");
const reflect = @import("reflect.zig");

const Root = @This();
_proto: *Graphics,
_current_scale: f64 = 1,
_current_translate: ?*values.Point = null,
_animations_paused: bool = false,
_current_time: f64 = 0,

fn getElementById(self: *Root, id: []const u8) ?*Element {
    if (id.len == 0) return null;
    var tw = TreeWalker.Full.Elements.init(reflect.elementOf(self).asNode(), .{});
    while (tw.next()) |el| {
        const element_id = el.getAttributeSafe(comptime .wrap("id")) orelse continue;
        if (std.mem.eql(u8, element_id, id)) return el;
    }
    return null;
}

fn getCurrentScale(self: *const Root) f64 {
    return self._current_scale;
}

fn setCurrentScale(self: *Root, value: f64) void {
    if (value > 0) self._current_scale = value;
}

fn getCurrentTranslate(self: *Root, frame: *Frame) !*values.Point {
    if (self._current_translate) |point| return point;
    const point = try values.Point.init(0, 0, frame);
    self._current_translate = point;
    return point;
}

fn createSVGNumber(_: *Root, frame: *Frame) !*Number {
    return frame._factory.create(Number{});
}

fn createSVGLength(_: *Root, frame: *Frame) !*values.Length {
    return frame._factory.create(values.Length{});
}

fn createSVGAngle(_: *Root, frame: *Frame) !*values.Angle {
    return frame._factory.create(values.Angle{});
}

fn createSVGPoint(_: *Root, frame: *Frame) !*values.Point {
    return values.Point.init(0, 0, frame);
}

fn createSVGMatrix(_: *Root, frame: *Frame) !*DOMMatrix {
    return values.toDOMMatrix(.{}, frame);
}

fn createSVGRect(_: *Root, frame: *Frame) !*DOMRect {
    return DOMRect.init(0, 0, 0, 0, &frame.js.execution);
}

fn createSVGTransform(_: *Root, frame: *Frame) !*values.Transform {
    return values.Transform.create(.{}, frame);
}

fn createSVGTransformFromMatrix(_: *Root, matrix_: ?Matrix.DOMMatrixInit, frame: *Frame) !*values.Transform {
    return values.Transform.create(.{ .matrix = try values.affineFromInit(matrix_) }, frame);
}

// There is no SMIL timeline and no incremental redraw: these keep the state
// script can read back.
fn pauseAnimations(self: *Root) void {
    self._animations_paused = true;
}

fn unpauseAnimations(self: *Root) void {
    self._animations_paused = false;
}

fn animationsPaused(self: *const Root) bool {
    return self._animations_paused;
}

fn getCurrentTime(self: *const Root) f64 {
    return self._current_time;
}

fn setCurrentTime(self: *Root, seconds: f64) void {
    self._current_time = @max(0, seconds);
}

fn suspendRedraw(_: *Root, _: u32) u32 {
    return 1;
}

fn unsuspendRedraw(_: *Root, _: u32) void {}
fn noop(_: *Root) void {}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Root);

    pub const Meta = struct {
        pub const name = "SVGSVGElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const x = bridge.accessor(reflect.length(Root, "x", .x, "0"), null, .{});
    pub const y = bridge.accessor(reflect.length(Root, "y", .y, "0"), null, .{});
    pub const width = bridge.accessor(reflect.length(Root, "width", .x, "100%"), null, .{});
    pub const height = bridge.accessor(reflect.length(Root, "height", .y, "100%"), null, .{});
    pub const viewBox = bridge.accessor(reflect.viewBox(Root), null, .{});
    pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(Root), null, .{});
    pub const currentScale = bridge.accessor(Root.getCurrentScale, Root.setCurrentScale, .{});
    pub const currentTranslate = bridge.accessor(Root.getCurrentTranslate, null, .{});

    pub const getElementById = bridge.function(Root.getElementById, .{});
    pub const createSVGNumber = bridge.function(Root.createSVGNumber, .{});
    pub const createSVGLength = bridge.function(Root.createSVGLength, .{});
    pub const createSVGAngle = bridge.function(Root.createSVGAngle, .{});
    pub const createSVGPoint = bridge.function(Root.createSVGPoint, .{});
    pub const createSVGMatrix = bridge.function(Root.createSVGMatrix, .{});
    pub const createSVGRect = bridge.function(Root.createSVGRect, .{});
    pub const createSVGTransform = bridge.function(Root.createSVGTransform, .{});
    pub const createSVGTransformFromMatrix = bridge.function(Root.createSVGTransformFromMatrix, .{});

    pub const pauseAnimations = bridge.function(Root.pauseAnimations, .{});
    pub const unpauseAnimations = bridge.function(Root.unpauseAnimations, .{});
    pub const animationsPaused = bridge.function(Root.animationsPaused, .{});
    pub const getCurrentTime = bridge.function(Root.getCurrentTime, .{});
    pub const setCurrentTime = bridge.function(Root.setCurrentTime, .{});
    pub const suspendRedraw = bridge.function(Root.suspendRedraw, .{});
    pub const unsuspendRedraw = bridge.function(Root.unsuspendRedraw, .{});
    pub const unsuspendRedrawAll = bridge.function(Root.noop, .{});
    pub const forceRedraw = bridge.function(Root.noop, .{});
    pub const deselectAll = bridge.function(Root.noop, .{});
};
