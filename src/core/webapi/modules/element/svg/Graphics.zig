// https://svgwg.org/svg2-draft/types.html#InterfaceSVGGraphicsElement

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const DOMMatrix = @import("../../dom/DOMMatrix.zig");
const SVGRect = @import("../../dom/SVGRect.zig");
const values = @import("../../svg/values.zig");
const Svg = @import("../Svg.zig");
const reflect = @import("reflect.zig");
const shapes = @import("shapes.zig");

const Graphics = @This();
_proto: *Svg,

pub fn getBBox(self: *Graphics, frame: *Frame) !*SVGRect {
    const owner = reflect.elementOf(self).asNode().ownerFrame(frame);
    const box = try shapes.boundingBox(self._proto, owner);
    return SVGRect.init(box.x, box.y, box.width, box.height, owner);
}

fn getCTM(self: *Graphics, frame: *Frame) !?*DOMMatrix {
    const matrix = shapes.matrixToViewport(reflect.elementOf(self), false, frame) orelse return null;
    return try values.toDOMMatrix(matrix, frame);
}

fn getScreenCTM(self: *Graphics, frame: *Frame) !?*DOMMatrix {
    const element = reflect.elementOf(self);
    if (!element.asNode().isConnected()) return null;
    const matrix = shapes.screenMatrix(element, frame) orelse return null;
    return try values.toDOMMatrix(matrix, frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Graphics);

    pub const Meta = struct {
        pub const name = "SVGGraphicsElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const transform = bridge.accessor(reflect.transformList(Graphics, "transform"), null, .{});
    pub const requiredExtensions = bridge.accessor(reflect.stringList(Graphics, "requiredExtensions", ' '), null, .{});
    pub const systemLanguage = bridge.accessor(reflect.stringList(Graphics, "systemLanguage", ','), null, .{});
    pub const getBBox = bridge.function(Graphics.getBBox, .{});
    pub const getCTM = bridge.function(Graphics.getCTM, .{});
    pub const getScreenCTM = bridge.function(Graphics.getScreenCTM, .{});
};
