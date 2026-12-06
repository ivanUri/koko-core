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
const js = @import("../../js/js.zig");

const Frame = @import("../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const DOMRect = @import("../../dom/DOMRect.zig");
const SVGRect = @import("../../dom/SVGRect.zig");
pub const Generic = @import("svg/Generic.zig");

const String = @import("../../../support/string.zig").String;
const SvgIntelligent = @import("../../../runtime/profile/SvgIntelligent.zig");

const Svg = @This();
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
// Koko is headless and does not perform SVG layout, so geometry queries
// return heuristic estimates based on text content and character counting.
// This provides deterministic values for fingerprinting and basic layout code
// without requiring a full SVG rendering engine.

fn estimateSvgFontSize(self: *Svg) f64 {
    const raw = self.asElement().getAttributeSafe(comptime .wrap("font-size")) orelse return 16.0;
    const value = std.fmt.parseFloat(f64, raw) catch return 16.0;
    return if (std.math.isFinite(value) and value > 0) value else 16.0;
}

fn estimateSvgTextWidth(self: *Svg, frame: *Frame) f64 {
    const text_content = self.asNode().getTextContentAlloc(frame.call_arena) catch return 0.0;
    const codepoints = std.unicode.utf8CountCodepoints(text_content) catch text_content.len;
    if (codepoints == 0) return 0.0;

    const font_size = estimateSvgFontSize(self);
    const avg_char_width = font_size * 0.55;
    return @as(f64, @floatFromInt(codepoints)) * avg_char_width;
}

fn estimateSvgTextHeight(self: *Svg) f64 {
    return estimateSvgFontSize(self);
}

fn creepSvgProbeActive(element: *const Element, frame: *Frame) bool {
    const el: *Element = @constCast(element);
    const doc = el.asNode().ownerDocument(frame) orelse frame.document;
    return doc.getElementById("svgBox", frame) != null;
}

fn svgFrame(self: *Svg, frame: *Frame) *Frame {
    return self.asNode().ownerFrame(frame);
}

/// https://svgwg.org/svg2-draft/coords.html#__svg__SVGGraphicsElement__getBBox
pub fn getBBox(self: *Svg, frame: *Frame) !*SVGRect {
    const element = self.asElement();
    const owner = svgFrame(self, frame);
    const profile = owner.loadedProfile();

    if (profile.engine.provider(.svg) == .profile_baseline) {
        if (SvgIntelligent.lookupBBox(element, owner)) |box| {
            return SvgIntelligent.bboxToSvgRect(box, owner);
        }
    } else if (profile.mode.usesAntidetectOverrides()) {
        if (SvgIntelligent.isSvgBoxElement(element) or
            creepSvgProbeActive(element, owner) or
            SvgIntelligent.isCreepSvgGraphicsGroup(element, owner) or
            SvgIntelligent.isCreepEmojiContainer(element, owner))
        {
            return SvgIntelligent.bboxToSvgRect(SvgIntelligent.creepSvgBBox(owner), owner);
        }
    }

    const tag = self._tag_name.str();
    if (std.mem.eql(u8, tag, "rect") or std.mem.eql(u8, tag, "image")) {
        const x = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("x")) orelse "0") catch 0;
        const y = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("y")) orelse "0") catch 0;
        const width = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("width")) orelse "0") catch 0;
        const height = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("height")) orelse "0") catch 0;
        return SVGRect.init(x, y, @max(0, width), @max(0, height), owner);
    }
    if (std.mem.eql(u8, tag, "circle") or std.mem.eql(u8, tag, "ellipse")) {
        const r = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("r")) orelse "0") catch 0;
        const rx = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("rx")) orelse "") catch @max(0, r);
        const ry = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("ry")) orelse "") catch @max(0, r);
        const cx = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("cx")) orelse "0") catch 0;
        const cy = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("cy")) orelse "0") catch 0;
        return SVGRect.init(cx - rx, cy - ry, rx * 2, ry * 2, owner);
    }
    if (std.mem.eql(u8, tag, "line")) {
        const x1 = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("x1")) orelse "0") catch 0;
        const y1 = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("y1")) orelse "0") catch 0;
        const x2 = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("x2")) orelse "0") catch 0;
        const y2 = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("y2")) orelse "0") catch 0;
        return SVGRect.init(@min(x1, x2), @min(y1, y2), @abs(x2 - x1), @abs(y2 - y1), owner);
    }
    if (std.mem.eql(u8, tag, "text") or std.mem.eql(u8, tag, "tspan")) {
        const width = self.estimateSvgTextWidth(owner);
        const height = self.estimateSvgTextHeight();
        const x = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("x")) orelse "0") catch 0;
        const y = std.fmt.parseFloat(f64, element.getAttributeSafe(comptime .wrap("y")) orelse "0") catch 0;
        return SVGRect.init(x, y - height, width, height, owner);
    }
    return SVGRect.init(0, 0, 0, 0, owner);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getComputedTextLength
pub fn getComputedTextLength(self: *Svg, frame: *Frame) f64 {
    const element = self.asElement();
    const owner = svgFrame(self, frame);
    if (SvgIntelligent.lookupComputedTextLength(element, owner)) |len| {
        return DOMRect.quantizeCoord(len);
    }
    return self.estimateSvgTextWidth(owner);
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getSubStringLength
pub fn getSubStringLength(self: *Svg, char_num: u32, n_chars: u32, frame: *Frame) f64 {
    const element = self.asElement();
    if (SvgIntelligent.lookupSubStringLength(element, char_num, n_chars, frame)) |len| return len;
    const text_content = self.asNode().getTextContentAlloc(frame.call_arena) catch return 0.0;
    const codepoints = std.unicode.utf8CountCodepoints(text_content) catch text_content.len;
    const count: u32 = @intCast(@min(codepoints, @as(usize, std.math.maxInt(u32))));
    const start = @min(char_num, count);
    const end = start + @min(n_chars, count - start);
    const length = end - start;

    const font_size = estimateSvgFontSize(self);
    const avg_char_width = font_size * 0.55;
    return @as(f64, @floatFromInt(length)) * avg_char_width;
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getNumberOfChars
pub fn getNumberOfChars(self: *Svg, frame: *Frame) i32 {
    const element = self.asElement();
    if (SvgIntelligent.lookupNumberOfChars(element, frame)) |n| return n;
    const text_content = self.asNode().getTextContentAlloc(frame.call_arena) catch return 0;
    const codepoints = std.unicode.utf8CountCodepoints(text_content) catch text_content.len;
    return @intCast(@min(codepoints, @as(usize, std.math.maxInt(i32))));
}

/// https://svgwg.org/svg2-draft/text.html#__svg__SVGTextContentElement__getExtentOfChar
pub fn getExtentOfChar(self: *Svg, char_num: u32, frame: *Frame) !*SVGRect {
    const element = self.asElement();
    const owner = svgFrame(self, frame);
    const profile = owner.loadedProfile();
    const use_profile_baseline = profile.engine.provider(.svg) == .profile_baseline;
    const use_legacy_probe = profile.mode.usesAntidetectOverrides();

    if (use_profile_baseline or use_legacy_probe) {
        if (SvgIntelligent.isCreepSvgEmojiText(element)) {
            if (SvgIntelligent.lookupExtentOfChar(element, owner)) |ext| {
                return SvgIntelligent.extentToSvgRect(ext, owner);
            }
            if (use_legacy_probe) {
                return SvgIntelligent.extentToSvgRect(SvgIntelligent.creepSvgExtent(), owner);
            }
        }
        if (use_profile_baseline and SvgIntelligent.lookupExtentOfChar(element, owner)) |ext| {
            return SvgIntelligent.extentToSvgRect(ext, owner);
        }
    }

    const text_content = self.asNode().getTextContentAlloc(owner.call_arena) catch {
        return SVGRect.init(0, 0, 0, 0, owner);
    };
    const codepoints = std.unicode.utf8CountCodepoints(text_content) catch text_content.len;
    if (@as(usize, char_num) >= codepoints) return SVGRect.init(0, 0, 0, 0, owner);

    const font_size = estimateSvgFontSize(self);
    const avg_char_width = font_size * 0.55;
    const x = @as(f64, @floatFromInt(char_num)) * avg_char_width;
    return SVGRect.init(x, 0, avg_char_width, font_size, owner);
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

    pub const style = bridge.accessor(Svg.getStyle, null, .{});
    pub const getBBox = bridge.function(Svg.getBBox, .{});
    pub const getComputedTextLength = bridge.function(Svg.getComputedTextLength, .{});
    pub const getSubStringLength = bridge.function(Svg.getSubStringLength, .{});
    pub const getNumberOfChars = bridge.function(Svg.getNumberOfChars, .{});
    pub const getExtentOfChar = bridge.function(Svg.getExtentOfChar, .{});
    pub const getStartPositionOfChar = bridge.function(Svg.getStartPositionOfChar, .{});
    pub const getEndPositionOfChar = bridge.function(Svg.getEndPositionOfChar, .{});
    pub const getRotationOfChar = bridge.function(Svg.getRotationOfChar, .{});
    pub const getCharNumAtPosition = bridge.function(Svg.getCharNumAtPosition, .{});
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: Svg" {
    try testing.htmlRunner("element/svg", .{});
}
