// Outlines, bounding boxes and coordinate transforms of SVG elements, computed
// from presentation attributes. CSS `transform` is not applied.

const std = @import("std");

const Frame = @import("../../../../browser/Frame.zig");
const Element = @import("../../dom/Element.zig");
const Svg = @import("../Svg.zig");
const geometry = @import("../../svg/geometry.zig");
const values = @import("../../svg/values.zig");

fn len(element: *Element, name: []const u8, axis: values.Axis, frame: *Frame) f64 {
    return values.lengthAttribute(element, name, axis, "0", frame);
}

fn is(element: *Element, name: []const u8) bool {
    return element._namespace == .svg and std.mem.eql(u8, element.getLocalName(), name);
}

/// The outline of a basic shape or path, allocated in the call arena. Null for
/// elements that are not geometry.
pub fn outline(element: *Element, frame: *Frame) !?geometry.Outline {
    var out: geometry.Outline = .{ .arena = frame.call_arena };
    if (is(element, "rect")) {
        var rx = len(element, "rx", .x, frame);
        var ry = len(element, "ry", .y, frame);
        if (values.attr(element, "rx") == null) rx = ry;
        if (values.attr(element, "ry") == null) ry = rx;
        try out.rect(len(element, "x", .x, frame), len(element, "y", .y, frame), len(element, "width", .x, frame), len(element, "height", .y, frame), rx, ry);
    } else if (is(element, "circle")) {
        const r = len(element, "r", .other, frame);
        try out.ellipse(len(element, "cx", .x, frame), len(element, "cy", .y, frame), r, r);
    } else if (is(element, "ellipse")) {
        try out.ellipse(len(element, "cx", .x, frame), len(element, "cy", .y, frame), len(element, "rx", .x, frame), len(element, "ry", .y, frame));
    } else if (is(element, "line")) {
        try out.moveTo(.{ .x = len(element, "x1", .x, frame), .y = len(element, "y1", .y, frame) });
        try out.lineTo(.{ .x = len(element, "x2", .x, frame), .y = len(element, "y2", .y, frame) });
    } else if (is(element, "polyline") or is(element, "polygon")) {
        try out.polyline(values.attr(element, "points") orelse "", is(element, "polygon"));
    } else if (is(element, "path")) {
        try out.path(values.attr(element, "d") orelse "");
    } else return null;
    return out;
}

fn isRendered(element: *Element) bool {
    const hidden = [_][]const u8{ "defs", "symbol", "marker", "clipPath", "mask", "pattern", "linearGradient", "radialGradient", "filter", "title", "desc", "metadata", "style", "script" };
    for (hidden) |name| {
        if (is(element, name)) return false;
    }
    return element._namespace == .svg;
}

/// The bounding box in the element's own user space.
pub fn boundingBox(svg: *Svg, frame: *Frame) anyerror!geometry.Box {
    const element = svg.asElement();
    if (try outline(element, frame)) |shape| return shape.bounds();

    if (is(element, "image") or is(element, "foreignObject") or is(element, "use")) {
        return .{
            .x = len(element, "x", .x, frame),
            .y = len(element, "y", .y, frame),
            .width = @max(0, len(element, "width", .x, frame)),
            .height = @max(0, len(element, "height", .y, frame)),
        };
    }
    if (is(element, "text") or is(element, "tspan") or is(element, "textPath")) {
        const width = svg.textWidth(frame);
        const height = if (width > 0) svg.fontSize() else 0;
        return .{ .x = len(element, "x", .x, frame), .y = len(element, "y", .y, frame) - height, .width = width, .height = height };
    }

    var bounds: geometry.Bounds = .{};
    var next = element.asNode().firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        const child = node.is(Element) orelse continue;
        const child_svg = child.is(Svg) orelse continue;
        if (!isRendered(child)) continue;
        const box = try boundingBox(child_svg, frame);
        if (box.width == 0 and box.height == 0) continue;
        bounds.addBox(box, ownTransform(child, frame));
    }
    return bounds.toBox();
}

/// The `viewBox` mapping (and position) an `<svg>` establishes for its content.
fn viewportTransform(element: *Element, nested: bool, frame: *Frame) geometry.Affine {
    var result: geometry.Affine = .{};
    if (nested) result = geometry.Affine.translate(len(element, "x", .x, frame), len(element, "y", .y, frame));
    const box = values.parseBox(values.attr(element, "viewBox") orelse return result) orelse return result;
    const rect = element.getBoundingClientRect(element.asNode().ownerFrame(frame));
    const ratio = values.Ratio.parse(values.attr(element, "preserveAspectRatio") orelse "");
    return result.multiply(ratio.transform(box, rect.getWidth(), rect.getHeight()));
}

fn ownTransform(element: *Element, frame: *Frame) geometry.Affine {
    var result = geometry.parseTransform(values.attr(element, "transform") orelse "");
    if (is(element, "use")) {
        result = result.multiply(geometry.Affine.translate(len(element, "x", .x, frame), len(element, "y", .y, frame)));
    }
    return result;
}

/// The transform from the element's user space to its nearest viewport, or to
/// the outermost one when `to_root` is set. Null when there is no viewport.
pub fn matrixToViewport(element: *Element, to_root: bool, frame: *Frame) ?geometry.Affine {
    var matrix: geometry.Affine = .{};
    var current: ?*Element = element;
    while (current) |el| : (current = el.asNode().parentElement()) {
        if (el._namespace != .svg) return null;
        if (is(el, "svg")) {
            const parent = el.asNode().parentElement();
            const nested = parent != null and parent.?._namespace == .svg;
            matrix = viewportTransform(el, nested, frame).multiply(matrix);
            if (!nested) return matrix;
            if (!to_root and el != element) return matrix;
        } else {
            matrix = ownTransform(el, frame).multiply(matrix);
        }
    }
    return null;
}

pub fn screenMatrix(element: *Element, frame: *Frame) ?geometry.Affine {
    const matrix = matrixToViewport(element, true, frame) orelse return null;
    var root = element;
    while (root.asNode().parentElement()) |parent| {
        if (parent._namespace != .svg) break;
        root = parent;
    }
    const rect = root.getBoundingClientRect(root.asNode().ownerFrame(frame));
    return geometry.Affine.translate(rect.getX(), rect.getY()).multiply(matrix);
}
