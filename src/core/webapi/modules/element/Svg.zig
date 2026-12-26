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
const DOMRect = @import("../dom/DOMRect.zig");
const SVGRect = @import("../dom/SVGRect.zig");
pub const Generic = @import("svg/Generic.zig");

const String = @import("../../../../support/string.zig").String;

const Svg = @This();
pub const _webapi_svg_element = true;
_type: Type,
_proto: *Element,
_tag_name: String, // Svg elements are case-preserving

pub const Type = union(enum) {
    svg,
    generic: *Generic,
};

pub fn is(self: *Svg, comptime T: type) ?*T {
    const info = @typeInfo(Type).@"union";
    inline for (info.field_names, info.field_types) |name, field_type| {
        if (@field(Type, name) == self._type) {
            if (field_type == T) {
                return &@field(self._type, name);
            }
            if (field_type == *T) {
                return @field(self._type, name);
            }
        }
    }
    return null;
}

pub fn asElement(self: *Svg) *Element {
    return self._proto;
}
pub fn asNode(self: *Svg) *Node {
    return self.asElement().asNode();
}

// ---------------------------------------------------------------------------
// SVGGraphicsElement / SVGTextContentElement geometry surface
// ---------------------------------------------------------------------------
//
// SVG text geometry remains an approximation until a full SVG layout engine
// exists. Derive it from document text and presentation attributes, never
// from element IDs, CSS class names or recorded browser probe results.
const default_font_size: f64 = 16;
const estimated_glyph_width_ratio: f64 = 0.55;

fn numericAttribute(element: *const Element, comptime name: []const u8) ?f64 {
    const raw = element.getAttributeSafe(comptime .wrap(name)) orelse return null;
    const trimmed = std.mem.trim(u8, raw, " \t\r\n");
    const number = if (std.mem.endsWith(u8, trimmed, "px")) trimmed[0 .. trimmed.len - 2] else trimmed;
    const value = std.fmt.parseFloat(f64, number) catch return null;
    return if (std.math.isFinite(value)) value else null;
}

fn estimateSvgFontSize(self: *Svg) f64 {
    const size = numericAttribute(self.asElement(), "font-size") orelse default_font_size;
    return @max(0, size);
}

fn textLength(self: *Svg, frame: *Frame) usize {
    const text = self.asNode().getTextContentAlloc(frame.call_arena) catch return 0;
    return std.unicode.utf8CountCodepoints(text) catch text.len;
}

fn estimateSvgTextWidth(self: *Svg, frame: *Frame) f64 {
    return @as(f64, @floatFromInt(self.textLength(frame))) * self.estimateSvgFontSize() * estimated_glyph_width_ratio;
}

fn svgFrame(self: *Svg, frame: *Frame) *Frame {
    return self.asNode().ownerFrame(frame);
}

/// https://svgwg.org/svg2-draft/coords.html#__svg__SVGGraphicsElement__getBBox
pub fn getBBox(self: *Svg, frame: *Frame) !*SVGRect {
    const owner = svgFrame(self, frame);
    const element = self.asElement();
    const tag = self._tag_name.str();
    if (std.mem.eql(u8, tag, "rect") or std.mem.eql(u8, tag, "image")) {
        return SVGRect.init(numericAttribute(element, "x") orelse 0, numericAttribute(element, "y") orelse 0, @max(0, numericAttribute(element, "width") orelse 0), @max(0, numericAttribute(element, "height") orelse 0), owner);
    }
    if (std.mem.eql(u8, tag, "circle") or std.mem.eql(u8, tag, "ellipse")) {
        const r = @max(0, numericAttribute(element, "r") orelse 0);
        const rx = @max(0, numericAttribute(element, "rx") orelse r);
        const ry = @max(0, numericAttribute(element, "ry") orelse r);
        return SVGRect.init((numericAttribute(element, "cx") orelse 0) - rx, (numericAttribute(element, "cy") orelse 0) - ry, rx * 2, ry * 2, owner);
    }
    if (std.mem.eql(u8, tag, "line")) {
        const x1 = numericAttribute(element, "x1") orelse 0;
        const y1 = numericAttribute(element, "y1") orelse 0;
        const x2 = numericAttribute(element, "x2") orelse 0;
        const y2 = numericAttribute(element, "y2") orelse 0;
        return SVGRect.init(@min(x1, x2), @min(y1, y2), @abs(x2 - x1), @abs(y2 - y1), owner);
    }
    const width = self.estimateSvgTextWidth(owner);
    const height = if (width > 0) self.estimateSvgFontSize() else 0;
    return SVGRect.init(numericAttribute(element, "x") orelse 0, (numericAttribute(element, "y") orelse 0) - height, width, height, owner);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getComputedTextLength
pub fn getComputedTextLength(self: *Svg, frame: *Frame) f64 {
    return self.estimateSvgTextWidth(svgFrame(self, frame));
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getSubStringLength
pub fn getSubStringLength(self: *Svg, char_num: u32, n_chars: u32, frame: *Frame) f64 {
    const count = self.textLength(svgFrame(self, frame));
    const start = @min(@as(usize, char_num), count);
    const length = @min(@as(usize, n_chars), count - start);
    return @as(f64, @floatFromInt(length)) * self.estimateSvgFontSize() * estimated_glyph_width_ratio;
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
    const height = self.estimateSvgFontSize();
    const width = height * estimated_glyph_width_ratio;
    const x = (numericAttribute(element, "x") orelse 0) + @as(f64, @floatFromInt(char_num)) * width;
    const y = (numericAttribute(element, "y") orelse 0) - height;
    return SVGRect.init(x, y, width, height, owner);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getStartPositionOfChar
pub fn getStartPositionOfChar(_: *Svg, _: u32, frame: *Frame) !*DOMRect {
    // Spec returns SVGPoint; DOMRect with width=height=0 satisfies the
    // x/y probe pattern used by tests/fingerprinting until we add SVGPoint.
    return DOMRect.init(0, 0, 0, 0, frame);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getEndPositionOfChar
pub fn getEndPositionOfChar(_: *Svg, _: u32, frame: *Frame) !*DOMRect {
    return DOMRect.init(0, 0, 0, 0, frame);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getRotationOfChar
pub fn getRotationOfChar(_: *Svg, _: u32) f64 {
    return 0;
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getCharNumAtPosition
pub fn getCharNumAtPosition(_: *Svg, _: f64, _: f64) i32 {
    return -1;
}

/// CSSOM `Element.style` — required for React/Next hydration of SVG icons
/// (`host.style.fill = ...`). HTMLElement already exposes this; SVGElement
/// must too because Element.prototype.style is not always visible on the
/// SVG prototype chain in our bridge.
pub fn getStyle(self: *Svg, frame: *Frame) !*@import("../css/CSSStyleProperties.zig") {
    return self.asElement().getOrCreateStyle(frame);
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
    pub const getBBox = bridge.function(Svg.getBBox, .{});
    pub const getComputedTextLength = bridge.function(Svg.getComputedTextLength, .{});
    pub const getSubStringLength = bridge.function(Svg.getSubStringLength, .{});
    pub const getNumberOfChars = bridge.function(Svg.getNumberOfChars, .{});
    pub const getExtentOfChar = bridge.function(Svg.getExtentOfChar, .{});
    pub const getStartPositionOfChar = bridge.function(Svg.getStartPositionOfChar, .{});
    pub const getEndPositionOfChar = bridge.function(Svg.getEndPositionOfChar, .{});
    pub const getRotationOfChar = bridge.function(Svg.getRotationOfChar, .{});
    pub const getCharNumAtPosition = bridge.function(Svg.getCharNumAtPosition, .{});

    // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
    pub const autofocus = bridge.accessor(Reflection.Boolean(Svg, "autofocus").get, Reflection.Boolean(Svg, "autofocus").set, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: Svg" {
    try testing.htmlRunner("element/svg", .{});
}
