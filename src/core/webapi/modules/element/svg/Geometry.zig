// https://svgwg.org/svg2-draft/types.html#InterfaceSVGGeometryElement

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Matrix = @import("../../dom/DOMMatrixReadOnly.zig");
const geometry = @import("../../svg/geometry.zig");
const values = @import("../../svg/values.zig");
const Graphics = @import("Graphics.zig");
const reflect = @import("reflect.zig");
const shapes = @import("shapes.zig");

const Geometry = @This();
_proto: *Graphics,

fn outlineOf(self: *Geometry, frame: *Frame) !geometry.Outline {
    return (try shapes.outline(reflect.elementOf(self), frame)) orelse .{ .arena = frame.call_arena };
}

fn getTotalLength(self: *Geometry, frame: *Frame) !f64 {
    return (try self.outlineOf(frame)).length();
}

fn getPointAtLength(self: *Geometry, distance: f64, frame: *Frame) !*values.Point {
    const shape = try self.outlineOf(frame);
    const point = shape.pointAtLength(distance) orelse return error.InvalidStateError;
    return values.Point.init(point.x, point.y, frame);
}

const PointInit = struct { x: f64 = 0, y: f64 = 0 };

fn isPointInFill(self: *Geometry, point_: ?PointInit, frame: *Frame) !bool {
    const point = point_ orelse PointInit{};
    const element = reflect.elementOf(self);
    const rule = values.attr(element, "fill-rule") orelse "nonzero";
    const shape = try self.outlineOf(frame);
    return shape.contains(.{ .x = point.x, .y = point.y }, @import("std").mem.eql(u8, rule, "evenodd"));
}

fn isPointInStroke(self: *Geometry, point_: ?PointInit, frame: *Frame) !bool {
    const point = point_ orelse PointInit{};
    const element = reflect.elementOf(self);
    if (values.attr(element, "stroke") == null) return false;
    const width = values.lengthAttribute(element, "stroke-width", .other, "1", frame);
    return (try self.outlineOf(frame)).strokeContains(.{ .x = point.x, .y = point.y }, width);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Geometry);

    pub const Meta = struct {
        pub const name = "SVGGeometryElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const pathLength = bridge.accessor(reflect.number(Geometry, "pathLength", 0), null, .{});
    pub const getTotalLength = bridge.function(Geometry.getTotalLength, .{});
    pub const getPointAtLength = bridge.function(Geometry.getPointAtLength, .{ .dom_exception = true });
    pub const isPointInFill = bridge.function(Geometry.isPointInFill, .{});
    pub const isPointInStroke = bridge.function(Geometry.isPointInStroke, .{});
};
