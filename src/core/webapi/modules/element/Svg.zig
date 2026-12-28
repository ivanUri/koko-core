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

const std = @import("std");
const Reflection = @import("html/AttributeReflection.zig");
const js = @import("../../../js/js.zig");

const Frame = @import("../../../browser/Frame.zig");
const Node = @import("../dom/Node.zig");
const Element = @import("../dom/Element.zig");
const SVGRect = @import("../dom/SVGRect.zig");
const AnimatedString = @import("../svg/AnimatedString.zig");

const Anchor = @import("svg/Anchor.zig");
const Rect = @import("svg/Rect.zig");
const SvgRoot = @import("svg/SvgRoot.zig");
pub const Graphics = @import("svg/Graphics.zig");
pub const Geometry = @import("svg/Geometry.zig");
pub const classes = @import("svg/classes.zig");

const String = @import("../../../../support/string.zig").String;

const Svg = @This();
pub const _webapi_svg_element = true;
_type: Type,
_proto: *Element,
_tag_name: String, // Svg elements are case-preserving
_tag: Element.Tag = .unknown,

/// The concrete interface of the element. Abstract interfaces are reached by
/// following `_proto` from here. `unknown` is a plain `SVGElement`.
pub const Type = union(enum) {
    unknown: void,
    svg: *SvgRoot,
    a: *Anchor,
    rect: *Rect,
    g: *classes.G,
    defs: *classes.Defs,
    @"switch": *classes.Switch,
    use: *classes.Use,
    image: *classes.Image,
    foreignObject: *classes.ForeignObject,
    symbol: *classes.Symbol,
    circle: *classes.Circle,
    ellipse: *classes.Ellipse,
    line: *classes.Line,
    path: *classes.Path,
    polygon: *classes.Polygon,
    polyline: *classes.Polyline,
    text: *classes.Text,
    tspan: *classes.TSpan,
    textPath: *classes.TextPath,
    linearGradient: *classes.LinearGradient,
    radialGradient: *classes.RadialGradient,
    stop: *classes.Stop,
    pattern: *classes.Pattern,
    marker: *classes.Marker,
    clipPath: *classes.ClipPath,
    mask: *classes.Mask,
    view: *classes.View,
    title: *classes.Title,
    desc: *classes.Desc,
    metadata: *classes.Metadata,
    script: *classes.Script,
    style: *classes.Style,
    filter: *classes.Filter,
    feBlend: *classes.FEBlend,
    feColorMatrix: *classes.FEColorMatrix,
    feComponentTransfer: *classes.FEComponentTransfer,
    feFuncR: *classes.FEFuncR,
    feFuncG: *classes.FEFuncG,
    feFuncB: *classes.FEFuncB,
    feFuncA: *classes.FEFuncA,
    feComposite: *classes.FEComposite,
    feConvolveMatrix: *classes.FEConvolveMatrix,
    feDiffuseLighting: *classes.FEDiffuseLighting,
    feSpecularLighting: *classes.FESpecularLighting,
    feDisplacementMap: *classes.FEDisplacementMap,
    feDistantLight: *classes.FEDistantLight,
    fePointLight: *classes.FEPointLight,
    feSpotLight: *classes.FESpotLight,
    feDropShadow: *classes.FEDropShadow,
    feGaussianBlur: *classes.FEGaussianBlur,
    feFlood: *classes.FEFlood,
    feImage: *classes.FEImage,
    feMerge: *classes.FEMerge,
    feMergeNode: *classes.FEMergeNode,
    feMorphology: *classes.FEMorphology,
    feOffset: *classes.FEOffset,
    feTile: *classes.FETile,
    feTurbulence: *classes.FETurbulence,
    animate: *classes.Animate,
    set: *classes.Set,
    animateMotion: *classes.AnimateMotion,
    animateTransform: *classes.AnimateTransform,
    mpath: *classes.MPath,
};

/// Local names (case-sensitive) and the class each one creates.
pub const tags = .{
    .{ "svg", SvgRoot },
    .{ "a", Anchor },
    .{ "rect", Rect },
    .{ "g", classes.G },
    .{ "defs", classes.Defs },
    .{ "switch", classes.Switch },
    .{ "use", classes.Use },
    .{ "image", classes.Image },
    .{ "foreignObject", classes.ForeignObject },
    .{ "symbol", classes.Symbol },
    .{ "circle", classes.Circle },
    .{ "ellipse", classes.Ellipse },
    .{ "line", classes.Line },
    .{ "path", classes.Path },
    .{ "polygon", classes.Polygon },
    .{ "polyline", classes.Polyline },
    .{ "text", classes.Text },
    .{ "tspan", classes.TSpan },
    .{ "textPath", classes.TextPath },
    .{ "linearGradient", classes.LinearGradient },
    .{ "radialGradient", classes.RadialGradient },
    .{ "stop", classes.Stop },
    .{ "pattern", classes.Pattern },
    .{ "marker", classes.Marker },
    .{ "clipPath", classes.ClipPath },
    .{ "mask", classes.Mask },
    .{ "view", classes.View },
    .{ "title", classes.Title },
    .{ "desc", classes.Desc },
    .{ "metadata", classes.Metadata },
    .{ "script", classes.Script },
    .{ "style", classes.Style },
    .{ "filter", classes.Filter },
    .{ "feBlend", classes.FEBlend },
    .{ "feColorMatrix", classes.FEColorMatrix },
    .{ "feComponentTransfer", classes.FEComponentTransfer },
    .{ "feFuncR", classes.FEFuncR },
    .{ "feFuncG", classes.FEFuncG },
    .{ "feFuncB", classes.FEFuncB },
    .{ "feFuncA", classes.FEFuncA },
    .{ "feComposite", classes.FEComposite },
    .{ "feConvolveMatrix", classes.FEConvolveMatrix },
    .{ "feDiffuseLighting", classes.FEDiffuseLighting },
    .{ "feSpecularLighting", classes.FESpecularLighting },
    .{ "feDisplacementMap", classes.FEDisplacementMap },
    .{ "feDistantLight", classes.FEDistantLight },
    .{ "fePointLight", classes.FEPointLight },
    .{ "feSpotLight", classes.FESpotLight },
    .{ "feDropShadow", classes.FEDropShadow },
    .{ "feGaussianBlur", classes.FEGaussianBlur },
    .{ "feFlood", classes.FEFlood },
    .{ "feImage", classes.FEImage },
    .{ "feMerge", classes.FEMerge },
    .{ "feMergeNode", classes.FEMergeNode },
    .{ "feMorphology", classes.FEMorphology },
    .{ "feOffset", classes.FEOffset },
    .{ "feTile", classes.FETile },
    .{ "feTurbulence", classes.FETurbulence },
    .{ "animate", classes.Animate },
    .{ "set", classes.Set },
    .{ "animateMotion", classes.AnimateMotion },
    .{ "animateTransform", classes.AnimateTransform },
    .{ "mpath", classes.MPath },
};

pub fn is(self: *Svg, comptime T: type) ?*T {
    switch (self._type) {
        inline else => |leaf| return if (@TypeOf(leaf) == void) null else upcast(T, leaf),
    }
}

fn upcast(comptime T: type, node: anytype) ?*T {
    const Current = @TypeOf(node.*);
    if (Current == T) return node;
    if (Current == Svg) return null;
    return upcast(T, node._proto);
}

pub fn asElement(self: *Svg) *Element {
    return self._proto;
}
pub fn asNode(self: *Svg) *Node {
    return self.asElement().asNode();
}

const default_font_size: f64 = 16;
const estimated_glyph_width_ratio: f64 = 0.55;

fn numericAttribute(element: *const Element, comptime name: []const u8) ?f64 {
    const raw = element.getAttributeSafe(comptime .wrap(name)) orelse return null;
    const trimmed = std.mem.trim(u8, raw, " \t\r\n");
    const number = if (std.mem.endsWith(u8, trimmed, "px")) trimmed[0 .. trimmed.len - 2] else trimmed;
    const value = std.fmt.parseFloat(f64, number) catch return null;
    return if (std.math.isFinite(value)) value else null;
}

pub fn fontSize(self: *Svg) f64 {
    const size = numericAttribute(self.asElement(), "font-size") orelse default_font_size;
    return @max(0, size);
}

fn textLength(self: *Svg, frame: *Frame) usize {
    const text = self.asNode().getTextContentAlloc(frame.call_arena) catch return 0;
    return std.unicode.utf8CountCodepoints(text) catch text.len;
}

pub fn textWidth(self: *Svg, frame: *Frame) f64 {
    return @as(f64, @floatFromInt(self.textLength(frame))) * self.fontSize() * estimated_glyph_width_ratio;
}

fn svgFrame(self: *Svg, frame: *Frame) *Frame {
    return self.asNode().ownerFrame(frame);
}

/// https://svgwg.org/svg2-draft/coords.html#__svg__SVGGraphicsElement__getBBox
pub fn getComputedTextLength(self: *Svg, frame: *Frame) f64 {
    return self.textWidth(svgFrame(self, frame));
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getSubStringLength
pub fn getSubStringLength(self: *Svg, char_num: u32, n_chars: u32, frame: *Frame) f64 {
    const count = self.textLength(svgFrame(self, frame));
    const start = @min(@as(usize, char_num), count);
    const length = @min(@as(usize, n_chars), count - start);
    return @as(f64, @floatFromInt(length)) * self.fontSize() * estimated_glyph_width_ratio;
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getNumberOfChars
pub fn getNumberOfChars(self: *Svg, frame: *Frame) i32 {
    return @intCast(@min(self.textLength(svgFrame(self, frame)), std.math.maxInt(i32)));
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getExtentOfChar
pub fn getExtentOfChar(self: *Svg, char_num: u32, frame: *Frame) !*SVGRect {
    const owner = svgFrame(self, frame);
    if (char_num >= self.textLength(owner)) return SVGRect.init(0, 0, 0, 0, owner);
    const element = self.asElement();
    const height = self.fontSize();
    const width = height * estimated_glyph_width_ratio;
    const x = (numericAttribute(element, "x") orelse 0) + @as(f64, @floatFromInt(char_num)) * width;
    const y = (numericAttribute(element, "y") orelse 0) - height;
    return SVGRect.init(x, y, width, height, owner);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getStartPositionOfChar
pub fn getStyle(self: *Svg, frame: *Frame) !*@import("../css/CSSStyleProperties.zig") {
    return self.asElement().getOrCreateStyle(frame);
}

pub fn getAttributeStyleMap(self: *Svg, frame: *Frame) !*@import("../css/TypedOM.zig").StylePropertyMap {
    return self.asElement().getAttributeStyleMap(frame);
}

fn getClassName(self: *Svg, frame: *Frame) !*AnimatedString {
    return AnimatedString.of(self._proto, "class", self.svgFrame(frame));
}

/// The nearest ancestor `<svg>`, null for the outermost one.
fn getOwnerSVGElement(self: *Svg) ?*Element {
    var current = self.asNode().parentElement();
    while (current) |element| : (current = element.asNode().parentElement()) {
        if (element._namespace != .svg) return null;
        if (std.mem.eql(u8, element.getLocalName(), "svg")) return element;
    }
    return null;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Svg);

    pub const Meta = struct {
        pub const name = "SVGElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const style = bridge.accessor(Svg.getStyle, setStyle, .{});
    fn setStyle(self: *Svg, text: []const u8, frame: *Frame) !void {
        const style_props = try self.getStyle(frame);
        try style_props.asCSSStyleDeclaration().setCssText(text, frame);
    }
    pub const attributeStyleMap = bridge.accessor(Svg.getAttributeStyleMap, null, .{});
    pub const className = bridge.accessor(Svg.getClassName, null, .{});
    pub const ownerSVGElement = bridge.accessor(Svg.getOwnerSVGElement, null, .{});
    pub const viewportElement = bridge.accessor(Svg.getOwnerSVGElement, null, .{});
    // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
    pub const autofocus = bridge.accessor(Reflection.Boolean(Svg, "autofocus").get, Reflection.Boolean(Svg, "autofocus").set, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: Svg" {
    try testing.htmlRunner("element/svg", .{});
}
