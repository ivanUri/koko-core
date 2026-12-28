// The remaining SVG element interfaces. Each one only names its place in the
// hierarchy and the attributes it reflects.
// https://svgwg.org/svg2-draft/, https://drafts.fxtf.org/filter-effects/,
// https://drafts.fxtf.org/css-masking/, https://svgwg.org/specs/animations/

const std = @import("std");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Element = @import("../../dom/Element.zig");
const geometry = @import("../../svg/geometry.zig");
const lists = @import("../../svg/lists.zig");
const values = @import("../../svg/values.zig");
const Svg = @import("../Svg.zig");
const Graphics = @import("Graphics.zig");
const Geometry = @import("Geometry.zig");
const reflect = @import("reflect.zig");

const Keyword = values.Keyword;
const unit_types = reflect.unit_types;

pub const G = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(G);

        pub const Meta = struct {
            pub const name = "SVGGElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Defs = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Defs);

        pub const Meta = struct {
            pub const name = "SVGDefsElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Switch = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Switch);

        pub const Meta = struct {
            pub const name = "SVGSwitchElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Use = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Use);

        pub const Meta = struct {
            pub const name = "SVGUseElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const href = bridge.accessor(reflect.string(Use, "href"), null, .{});
        pub const x = bridge.accessor(reflect.length(Use, "x", .x, "0"), null, .{});
        pub const y = bridge.accessor(reflect.length(Use, "y", .y, "0"), null, .{});
        pub const width = bridge.accessor(reflect.length(Use, "width", .x, "0"), null, .{});
        pub const height = bridge.accessor(reflect.length(Use, "height", .y, "0"), null, .{});
    };
};

pub const Image = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Image);

        pub const Meta = struct {
            pub const name = "SVGImageElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const href = bridge.accessor(reflect.string(Image, "href"), null, .{});
        pub const x = bridge.accessor(reflect.length(Image, "x", .x, "0"), null, .{});
        pub const y = bridge.accessor(reflect.length(Image, "y", .y, "0"), null, .{});
        pub const width = bridge.accessor(reflect.length(Image, "width", .x, "0"), null, .{});
        pub const height = bridge.accessor(reflect.length(Image, "height", .y, "0"), null, .{});
        pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(
            Image,
        ), null, .{});
    };
};

pub const ForeignObject = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ForeignObject);

        pub const Meta = struct {
            pub const name = "SVGForeignObjectElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(reflect.length(ForeignObject, "x", .x, "0"), null, .{});
        pub const y = bridge.accessor(reflect.length(ForeignObject, "y", .y, "0"), null, .{});
        pub const width = bridge.accessor(reflect.length(ForeignObject, "width", .x, "0"), null, .{});
        pub const height = bridge.accessor(reflect.length(ForeignObject, "height", .y, "0"), null, .{});
    };
};

pub const Symbol = struct {
    _proto: *Graphics,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Symbol);

        pub const Meta = struct {
            pub const name = "SVGSymbolElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const viewBox = bridge.accessor(reflect.viewBox(
            Symbol,
        ), null, .{});
        pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(
            Symbol,
        ), null, .{});
    };
};

pub const Circle = struct {
    _proto: *Geometry,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Circle);

        pub const Meta = struct {
            pub const name = "SVGCircleElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const cx = bridge.accessor(reflect.length(Circle, "cx", .x, "0"), null, .{});
        pub const cy = bridge.accessor(reflect.length(Circle, "cy", .y, "0"), null, .{});
        pub const r = bridge.accessor(reflect.length(Circle, "r", .other, "0"), null, .{});
    };
};

pub const Ellipse = struct {
    _proto: *Geometry,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Ellipse);

        pub const Meta = struct {
            pub const name = "SVGEllipseElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const cx = bridge.accessor(reflect.length(Ellipse, "cx", .x, "0"), null, .{});
        pub const cy = bridge.accessor(reflect.length(Ellipse, "cy", .y, "0"), null, .{});
        pub const rx = bridge.accessor(reflect.length(Ellipse, "rx", .x, "0"), null, .{});
        pub const ry = bridge.accessor(reflect.length(Ellipse, "ry", .y, "0"), null, .{});
    };
};

pub const Line = struct {
    _proto: *Geometry,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Line);

        pub const Meta = struct {
            pub const name = "SVGLineElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x1 = bridge.accessor(reflect.length(Line, "x1", .x, "0"), null, .{});
        pub const y1 = bridge.accessor(reflect.length(Line, "y1", .y, "0"), null, .{});
        pub const x2 = bridge.accessor(reflect.length(Line, "x2", .x, "0"), null, .{});
        pub const y2 = bridge.accessor(reflect.length(Line, "y2", .y, "0"), null, .{});
    };
};

pub const Path = struct {
    _proto: *Geometry,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Path);

        pub const Meta = struct {
            pub const name = "SVGPathElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Polygon = struct {
    _proto: *Geometry,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Polygon);

        pub const Meta = struct {
            pub const name = "SVGPolygonElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const points = bridge.accessor(reflect.pointList(Polygon, false), null, .{});
        pub const animatedPoints = bridge.accessor(reflect.pointList(Polygon, true), null, .{});
    };
};

pub const Polyline = struct {
    _proto: *Geometry,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Polyline);

        pub const Meta = struct {
            pub const name = "SVGPolylineElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const points = bridge.accessor(reflect.pointList(Polyline, false), null, .{});
        pub const animatedPoints = bridge.accessor(reflect.pointList(Polyline, true), null, .{});
    };
};

pub const TextContent = struct {
    _proto: *Graphics,

    fn getTextLength(self: *TextContent, frame: *Frame) !*values.AnimatedLength {
        return reflect.length(TextContent, "textLength", .x, "0")(self, frame);
    }

    fn getNumberOfChars(self: *TextContent, frame: *Frame) i32 {
        return self._proto._proto.getNumberOfChars(frame);
    }

    fn getComputedTextLength(self: *TextContent, frame: *Frame) f64 {
        return self._proto._proto.getComputedTextLength(frame);
    }

    fn checkChar(self: *TextContent, index: u32, frame: *Frame) !void {
        if (index >= self.getNumberOfChars(frame)) return error.IndexSizeError;
    }

    fn getSubStringLength(self: *TextContent, start: u32, count: u32, frame: *Frame) !f64 {
        try self.checkChar(start, frame);
        return self._proto._proto.getSubStringLength(start, count, frame);
    }

    fn getStartPositionOfChar(self: *TextContent, index: u32, frame: *Frame) !*values.Point {
        try self.checkChar(index, frame);
        const extent = try self._proto._proto.getExtentOfChar(index, frame);
        return values.Point.init(extent.getX(), extent.getY() + extent.getHeight(), frame);
    }

    fn getEndPositionOfChar(self: *TextContent, index: u32, frame: *Frame) !*values.Point {
        try self.checkChar(index, frame);
        const extent = try self._proto._proto.getExtentOfChar(index, frame);
        return values.Point.init(extent.getX() + extent.getWidth(), extent.getY() + extent.getHeight(), frame);
    }

    fn getExtentOfChar(self: *TextContent, index: u32, frame: *Frame) !*@import("../../dom/SVGRect.zig") {
        try self.checkChar(index, frame);
        return self._proto._proto.getExtentOfChar(index, frame);
    }

    fn getRotationOfChar(self: *TextContent, index: u32, frame: *Frame) !f64 {
        try self.checkChar(index, frame);
        return 0;
    }

    const PointInit = struct { x: f64 = 0, y: f64 = 0 };

    fn getCharNumAtPosition(self: *TextContent, point_: ?PointInit, frame: *Frame) !i32 {
        const point = point_ orelse PointInit{};
        const count: u32 = @intCast(self.getNumberOfChars(frame));
        for (0..count) |i| {
            const extent = try self._proto._proto.getExtentOfChar(@intCast(i), frame);
            if (point.x >= extent.getX() and point.x < extent.getX() + extent.getWidth() and
                point.y >= extent.getY() and point.y < extent.getY() + extent.getHeight())
            {
                return @intCast(i);
            }
        }
        return -1;
    }

    /// Selection highlighting has no observable effect without rendering.
    fn selectSubString(self: *TextContent, start: u32, _: u32, frame: *Frame) !void {
        try self.checkChar(start, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TextContent);

        pub const Meta = struct {
            pub const name = "SVGTextContentElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const textLength = bridge.accessor(TextContent.getTextLength, null, .{});
        pub const lengthAdjust = bridge.accessor(reflect.enumeration(TextContent, "lengthAdjust", &.{ .{ "spacing", 1 }, .{ "spacingAndGlyphs", 2 } }, 1), null, .{});
        pub const getNumberOfChars = bridge.function(TextContent.getNumberOfChars, .{});
        pub const getComputedTextLength = bridge.function(TextContent.getComputedTextLength, .{});
        pub const getSubStringLength = bridge.function(TextContent.getSubStringLength, .{ .dom_exception = true });
        pub const getStartPositionOfChar = bridge.function(TextContent.getStartPositionOfChar, .{ .dom_exception = true });
        pub const getEndPositionOfChar = bridge.function(TextContent.getEndPositionOfChar, .{ .dom_exception = true });
        pub const getExtentOfChar = bridge.function(TextContent.getExtentOfChar, .{ .dom_exception = true });
        pub const getRotationOfChar = bridge.function(TextContent.getRotationOfChar, .{ .dom_exception = true });
        pub const getCharNumAtPosition = bridge.function(TextContent.getCharNumAtPosition, .{});
        pub const selectSubString = bridge.function(TextContent.selectSubString, .{ .dom_exception = true });
        pub const LENGTHADJUST_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const LENGTHADJUST_SPACING = bridge.property(1, .{ .template = true });
        pub const LENGTHADJUST_SPACINGANDGLYPHS = bridge.property(2, .{ .template = true });
    };
};

pub const TextPositioning = struct {
    _proto: *TextContent,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TextPositioning);

        pub const Meta = struct {
            pub const name = "SVGTextPositioningElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(reflect.lengthList(TextPositioning, "x"), null, .{});
        pub const y = bridge.accessor(reflect.lengthList(TextPositioning, "y"), null, .{});
        pub const dx = bridge.accessor(reflect.lengthList(TextPositioning, "dx"), null, .{});
        pub const dy = bridge.accessor(reflect.lengthList(TextPositioning, "dy"), null, .{});
        pub const rotate = bridge.accessor(reflect.numberList(TextPositioning, "rotate"), null, .{});
    };
};

pub const Text = struct {
    _proto: *TextPositioning,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Text);

        pub const Meta = struct {
            pub const name = "SVGTextElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const TSpan = struct {
    _proto: *TextPositioning,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TSpan);

        pub const Meta = struct {
            pub const name = "SVGTSpanElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const TextPath = struct {
    _proto: *TextContent,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TextPath);

        pub const Meta = struct {
            pub const name = "SVGTextPathElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const startOffset = bridge.accessor(reflect.length(TextPath, "startOffset", .other, "0"), null, .{});
        pub const method = bridge.accessor(reflect.enumeration(TextPath, "method", &.{ .{ "align", 1 }, .{ "stretch", 2 } }, 1), null, .{});
        pub const spacing = bridge.accessor(reflect.enumeration(TextPath, "spacing", &.{ .{ "auto", 1 }, .{ "exact", 2 } }, 2), null, .{});
        pub const href = bridge.accessor(reflect.string(TextPath, "href"), null, .{});
        pub const TEXTPATH_METHODTYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const TEXTPATH_METHODTYPE_ALIGN = bridge.property(1, .{ .template = true });
        pub const TEXTPATH_METHODTYPE_STRETCH = bridge.property(2, .{ .template = true });
        pub const TEXTPATH_SPACINGTYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const TEXTPATH_SPACINGTYPE_AUTO = bridge.property(1, .{ .template = true });
        pub const TEXTPATH_SPACINGTYPE_EXACT = bridge.property(2, .{ .template = true });
    };
};

pub const Gradient = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Gradient);

        pub const Meta = struct {
            pub const name = "SVGGradientElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const gradientUnits = bridge.accessor(reflect.enumeration(Gradient, "gradientUnits", unit_types, 2), null, .{});
        pub const gradientTransform = bridge.accessor(reflect.transformList(Gradient, "gradientTransform"), null, .{});
        pub const spreadMethod = bridge.accessor(reflect.enumeration(Gradient, "spreadMethod", &.{ .{ "pad", 1 }, .{ "reflect", 2 }, .{ "repeat", 3 } }, 1), null, .{});
        pub const href = bridge.accessor(reflect.string(Gradient, "href"), null, .{});
        pub const SVG_SPREADMETHOD_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_SPREADMETHOD_PAD = bridge.property(1, .{ .template = true });
        pub const SVG_SPREADMETHOD_REFLECT = bridge.property(2, .{ .template = true });
        pub const SVG_SPREADMETHOD_REPEAT = bridge.property(3, .{ .template = true });
    };
};

pub const LinearGradient = struct {
    _proto: *Gradient,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(LinearGradient);

        pub const Meta = struct {
            pub const name = "SVGLinearGradientElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x1 = bridge.accessor(reflect.length(LinearGradient, "x1", .x, "0"), null, .{});
        pub const y1 = bridge.accessor(reflect.length(LinearGradient, "y1", .y, "0"), null, .{});
        pub const x2 = bridge.accessor(reflect.length(LinearGradient, "x2", .x, "100%"), null, .{});
        pub const y2 = bridge.accessor(reflect.length(LinearGradient, "y2", .y, "0"), null, .{});
    };
};

pub const RadialGradient = struct {
    _proto: *Gradient,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RadialGradient);

        pub const Meta = struct {
            pub const name = "SVGRadialGradientElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const cx = bridge.accessor(reflect.length(RadialGradient, "cx", .x, "50%"), null, .{});
        pub const cy = bridge.accessor(reflect.length(RadialGradient, "cy", .y, "50%"), null, .{});
        pub const r = bridge.accessor(reflect.length(RadialGradient, "r", .other, "50%"), null, .{});
        pub const fx = bridge.accessor(reflect.length(RadialGradient, "fx", .x, "50%"), null, .{});
        pub const fy = bridge.accessor(reflect.length(RadialGradient, "fy", .y, "50%"), null, .{});
        pub const fr = bridge.accessor(reflect.length(RadialGradient, "fr", .other, "0%"), null, .{});
    };
};

pub const Stop = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Stop);

        pub const Meta = struct {
            pub const name = "SVGStopElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const offset = bridge.accessor(reflect.fraction(Stop, "offset"), null, .{});
    };
};

pub const Pattern = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Pattern);

        pub const Meta = struct {
            pub const name = "SVGPatternElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const patternUnits = bridge.accessor(reflect.enumeration(Pattern, "patternUnits", unit_types, 2), null, .{});
        pub const patternContentUnits = bridge.accessor(reflect.enumeration(Pattern, "patternContentUnits", unit_types, 1), null, .{});
        pub const patternTransform = bridge.accessor(reflect.transformList(Pattern, "patternTransform"), null, .{});
        pub const x = bridge.accessor(reflect.length(Pattern, "x", .x, "0"), null, .{});
        pub const y = bridge.accessor(reflect.length(Pattern, "y", .y, "0"), null, .{});
        pub const width = bridge.accessor(reflect.length(Pattern, "width", .x, "0"), null, .{});
        pub const height = bridge.accessor(reflect.length(Pattern, "height", .y, "0"), null, .{});
        pub const viewBox = bridge.accessor(reflect.viewBox(
            Pattern,
        ), null, .{});
        pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(
            Pattern,
        ), null, .{});
        pub const href = bridge.accessor(reflect.string(Pattern, "href"), null, .{});
    };
};

pub const Marker = struct {
    _proto: *Svg,

    fn setOrientToAuto(self: *Marker, frame: *Frame) !void {
        try values.setAttr(reflect.elementOf(self), "orient", "auto", frame);
    }

    fn setOrientToAngle(self: *Marker, angle: *values.Angle, frame: *Frame) !void {
        try values.setAttr(reflect.elementOf(self), "orient", try angle.getValueAsString(frame), frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Marker);

        pub const Meta = struct {
            pub const name = "SVGMarkerElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const refX = bridge.accessor(reflect.length(Marker, "refX", .x, "0"), null, .{});
        pub const refY = bridge.accessor(reflect.length(Marker, "refY", .y, "0"), null, .{});
        pub const markerUnits = bridge.accessor(reflect.enumeration(Marker, "markerUnits", &.{ .{ "userSpaceOnUse", 1 }, .{ "strokeWidth", 2 } }, 2), null, .{});
        pub const markerWidth = bridge.accessor(reflect.length(Marker, "markerWidth", .x, "3"), null, .{});
        pub const markerHeight = bridge.accessor(reflect.length(Marker, "markerHeight", .y, "3"), null, .{});
        pub const orientType = bridge.accessor(reflect.enumerationAs(Marker, "orient", "orientType", &.{ .{ "auto", 1 }, .{ "0", 2 }, .{ "auto-start-reverse", 0 } }, 2), null, .{});
        pub const orientAngle = bridge.accessor(reflect.angle(Marker, "orient"), null, .{});
        pub const viewBox = bridge.accessor(reflect.viewBox(
            Marker,
        ), null, .{});
        pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(
            Marker,
        ), null, .{});
        pub const setOrientToAuto = bridge.function(Marker.setOrientToAuto, .{});
        pub const setOrientToAngle = bridge.function(Marker.setOrientToAngle, .{});
        pub const SVG_MARKERUNITS_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_MARKERUNITS_USERSPACEONUSE = bridge.property(1, .{ .template = true });
        pub const SVG_MARKERUNITS_STROKEWIDTH = bridge.property(2, .{ .template = true });
        pub const SVG_MARKER_ORIENT_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_MARKER_ORIENT_AUTO = bridge.property(1, .{ .template = true });
        pub const SVG_MARKER_ORIENT_ANGLE = bridge.property(2, .{ .template = true });
    };
};

pub const ClipPath = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ClipPath);

        pub const Meta = struct {
            pub const name = "SVGClipPathElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const clipPathUnits = bridge.accessor(reflect.enumeration(ClipPath, "clipPathUnits", unit_types, 1), null, .{});
        pub const transform = bridge.accessor(reflect.transformList(ClipPath, "transform"), null, .{});
    };
};

pub const Mask = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Mask);

        pub const Meta = struct {
            pub const name = "SVGMaskElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const maskUnits = bridge.accessor(reflect.enumeration(Mask, "maskUnits", unit_types, 2), null, .{});
        pub const maskContentUnits = bridge.accessor(reflect.enumeration(Mask, "maskContentUnits", unit_types, 1), null, .{});
        pub const x = bridge.accessor(reflect.length(Mask, "x", .x, "-10%"), null, .{});
        pub const y = bridge.accessor(reflect.length(Mask, "y", .y, "-10%"), null, .{});
        pub const width = bridge.accessor(reflect.length(Mask, "width", .x, "120%"), null, .{});
        pub const height = bridge.accessor(reflect.length(Mask, "height", .y, "120%"), null, .{});
    };
};

pub const View = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(View);

        pub const Meta = struct {
            pub const name = "SVGViewElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const viewBox = bridge.accessor(reflect.viewBox(
            View,
        ), null, .{});
        pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(
            View,
        ), null, .{});
    };
};

pub const Title = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Title);

        pub const Meta = struct {
            pub const name = "SVGTitleElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Desc = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Desc);

        pub const Meta = struct {
            pub const name = "SVGDescElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Metadata = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Metadata);

        pub const Meta = struct {
            pub const name = "SVGMetadataElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Script = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Script);

        pub const Meta = struct {
            pub const name = "SVGScriptElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const href = bridge.accessor(reflect.string(Script, "href"), null, .{});
        pub const @"type" = bridge.accessor(typeAccessor(Script).get, typeAccessor(Script).set, .{});
    };
};

pub const Style = struct {
    _proto: *Svg,

    fn getMedia(self: *Style) []const u8 {
        return values.attr(reflect.elementOf(self), "media") orelse "all";
    }

    fn setMedia(self: *Style, value: []const u8, frame: *Frame) !void {
        try values.setAttr(reflect.elementOf(self), "media", value, frame);
    }

    fn getTitle(self: *Style) []const u8 {
        return values.attr(reflect.elementOf(self), "title") orelse "";
    }

    fn setTitle(self: *Style, value: []const u8, frame: *Frame) !void {
        try values.setAttr(reflect.elementOf(self), "title", value, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Style);

        pub const Meta = struct {
            pub const name = "SVGStyleElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const @"type" = bridge.accessor(typeAccessor(Style).get, typeAccessor(Style).set, .{});
        pub const media = bridge.accessor(Style.getMedia, Style.setMedia, .{});
        pub const title = bridge.accessor(Style.getTitle, Style.setTitle, .{});
    };
};

pub const Filter = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Filter);

        pub const Meta = struct {
            pub const name = "SVGFilterElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const filterUnits = bridge.accessor(reflect.enumeration(Filter, "filterUnits", unit_types, 2), null, .{});
        pub const primitiveUnits = bridge.accessor(reflect.enumeration(Filter, "primitiveUnits", unit_types, 1), null, .{});
        pub const x = bridge.accessor(reflect.length(Filter, "x", .x, "-10%"), null, .{});
        pub const y = bridge.accessor(reflect.length(Filter, "y", .y, "-10%"), null, .{});
        pub const width = bridge.accessor(reflect.length(Filter, "width", .x, "120%"), null, .{});
        pub const height = bridge.accessor(reflect.length(Filter, "height", .y, "120%"), null, .{});
        pub const href = bridge.accessor(reflect.string(Filter, "href"), null, .{});
    };
};

pub const FEBlend = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEBlend);

        pub const Meta = struct {
            pub const name = "SVGFEBlendElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEBlend, "in"), null, .{});
        pub const in2 = bridge.accessor(reflect.string(FEBlend, "in2"), null, .{});
        pub const mode = bridge.accessor(reflect.enumeration(FEBlend, "mode", &blend_modes, 1), null, .{});
        pub const x = bridge.accessor(reflect.length(FEBlend, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEBlend, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEBlend, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEBlend, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEBlend, "result"), null, .{});
        pub const SVG_FEBLEND_MODE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_FEBLEND_MODE_NORMAL = bridge.property(1, .{ .template = true });
        pub const SVG_FEBLEND_MODE_MULTIPLY = bridge.property(2, .{ .template = true });
        pub const SVG_FEBLEND_MODE_SCREEN = bridge.property(3, .{ .template = true });
        pub const SVG_FEBLEND_MODE_DARKEN = bridge.property(4, .{ .template = true });
        pub const SVG_FEBLEND_MODE_LIGHTEN = bridge.property(5, .{ .template = true });
        pub const SVG_FEBLEND_MODE_OVERLAY = bridge.property(6, .{ .template = true });
        pub const SVG_FEBLEND_MODE_COLOR_DODGE = bridge.property(7, .{ .template = true });
        pub const SVG_FEBLEND_MODE_COLOR_BURN = bridge.property(8, .{ .template = true });
        pub const SVG_FEBLEND_MODE_HARD_LIGHT = bridge.property(9, .{ .template = true });
        pub const SVG_FEBLEND_MODE_SOFT_LIGHT = bridge.property(10, .{ .template = true });
        pub const SVG_FEBLEND_MODE_DIFFERENCE = bridge.property(11, .{ .template = true });
        pub const SVG_FEBLEND_MODE_EXCLUSION = bridge.property(12, .{ .template = true });
        pub const SVG_FEBLEND_MODE_HUE = bridge.property(13, .{ .template = true });
        pub const SVG_FEBLEND_MODE_SATURATION = bridge.property(14, .{ .template = true });
        pub const SVG_FEBLEND_MODE_COLOR = bridge.property(15, .{ .template = true });
        pub const SVG_FEBLEND_MODE_LUMINOSITY = bridge.property(16, .{ .template = true });
    };
};

pub const FEColorMatrix = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEColorMatrix);

        pub const Meta = struct {
            pub const name = "SVGFEColorMatrixElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEColorMatrix, "in"), null, .{});
        pub const @"type" = bridge.accessor(reflect.enumeration(FEColorMatrix, "type", &.{ .{ "matrix", 1 }, .{ "saturate", 2 }, .{ "hueRotate", 3 }, .{ "luminanceToAlpha", 4 } }, 1), null, .{});
        pub const values = bridge.accessor(reflect.numberList(FEColorMatrix, "values"), null, .{});
        pub const x = bridge.accessor(reflect.length(FEColorMatrix, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEColorMatrix, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEColorMatrix, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEColorMatrix, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEColorMatrix, "result"), null, .{});
        pub const SVG_FECOLORMATRIX_TYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_FECOLORMATRIX_TYPE_MATRIX = bridge.property(1, .{ .template = true });
        pub const SVG_FECOLORMATRIX_TYPE_SATURATE = bridge.property(2, .{ .template = true });
        pub const SVG_FECOLORMATRIX_TYPE_HUEROTATE = bridge.property(3, .{ .template = true });
        pub const SVG_FECOLORMATRIX_TYPE_LUMINANCETOALPHA = bridge.property(4, .{ .template = true });
    };
};

pub const FEComponentTransfer = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEComponentTransfer);

        pub const Meta = struct {
            pub const name = "SVGFEComponentTransferElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEComponentTransfer, "in"), null, .{});
        pub const x = bridge.accessor(reflect.length(FEComponentTransfer, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEComponentTransfer, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEComponentTransfer, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEComponentTransfer, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEComponentTransfer, "result"), null, .{});
    };
};

pub const TransferFunction = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TransferFunction);

        pub const Meta = struct {
            pub const name = "SVGComponentTransferFunctionElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const @"type" = bridge.accessor(reflect.enumeration(TransferFunction, "type", &.{ .{ "identity", 1 }, .{ "table", 2 }, .{ "discrete", 3 }, .{ "linear", 4 }, .{ "gamma", 5 } }, 1), null, .{});
        pub const tableValues = bridge.accessor(reflect.numberList(TransferFunction, "tableValues"), null, .{});
        pub const slope = bridge.accessor(reflect.number(TransferFunction, "slope", 1), null, .{});
        pub const intercept = bridge.accessor(reflect.number(TransferFunction, "intercept", 0), null, .{});
        pub const amplitude = bridge.accessor(reflect.number(TransferFunction, "amplitude", 1), null, .{});
        pub const exponent = bridge.accessor(reflect.number(TransferFunction, "exponent", 1), null, .{});
        pub const offset = bridge.accessor(reflect.number(TransferFunction, "offset", 0), null, .{});
        pub const SVG_FECOMPONENTTRANSFER_TYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_FECOMPONENTTRANSFER_TYPE_IDENTITY = bridge.property(1, .{ .template = true });
        pub const SVG_FECOMPONENTTRANSFER_TYPE_TABLE = bridge.property(2, .{ .template = true });
        pub const SVG_FECOMPONENTTRANSFER_TYPE_DISCRETE = bridge.property(3, .{ .template = true });
        pub const SVG_FECOMPONENTTRANSFER_TYPE_LINEAR = bridge.property(4, .{ .template = true });
        pub const SVG_FECOMPONENTTRANSFER_TYPE_GAMMA = bridge.property(5, .{ .template = true });
    };
};

pub const FEFuncR = struct {
    _proto: *TransferFunction,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEFuncR);

        pub const Meta = struct {
            pub const name = "SVGFEFuncRElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const FEFuncG = struct {
    _proto: *TransferFunction,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEFuncG);

        pub const Meta = struct {
            pub const name = "SVGFEFuncGElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const FEFuncB = struct {
    _proto: *TransferFunction,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEFuncB);

        pub const Meta = struct {
            pub const name = "SVGFEFuncBElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const FEFuncA = struct {
    _proto: *TransferFunction,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEFuncA);

        pub const Meta = struct {
            pub const name = "SVGFEFuncAElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const FEComposite = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEComposite);

        pub const Meta = struct {
            pub const name = "SVGFECompositeElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEComposite, "in"), null, .{});
        pub const in2 = bridge.accessor(reflect.string(FEComposite, "in2"), null, .{});
        pub const operator = bridge.accessor(reflect.enumeration(FEComposite, "operator", &.{ .{ "over", 1 }, .{ "in", 2 }, .{ "out", 3 }, .{ "atop", 4 }, .{ "xor", 5 }, .{ "arithmetic", 6 }, .{ "lighter", 7 } }, 1), null, .{});
        pub const k1 = bridge.accessor(reflect.number(FEComposite, "k1", 0), null, .{});
        pub const k2 = bridge.accessor(reflect.number(FEComposite, "k2", 0), null, .{});
        pub const k3 = bridge.accessor(reflect.number(FEComposite, "k3", 0), null, .{});
        pub const k4 = bridge.accessor(reflect.number(FEComposite, "k4", 0), null, .{});
        pub const x = bridge.accessor(reflect.length(FEComposite, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEComposite, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEComposite, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEComposite, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEComposite, "result"), null, .{});
        pub const SVG_FECOMPOSITE_OPERATOR_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_FECOMPOSITE_OPERATOR_OVER = bridge.property(1, .{ .template = true });
        pub const SVG_FECOMPOSITE_OPERATOR_IN = bridge.property(2, .{ .template = true });
        pub const SVG_FECOMPOSITE_OPERATOR_OUT = bridge.property(3, .{ .template = true });
        pub const SVG_FECOMPOSITE_OPERATOR_ATOP = bridge.property(4, .{ .template = true });
        pub const SVG_FECOMPOSITE_OPERATOR_XOR = bridge.property(5, .{ .template = true });
        pub const SVG_FECOMPOSITE_OPERATOR_ARITHMETIC = bridge.property(6, .{ .template = true });
    };
};

pub const FEConvolveMatrix = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEConvolveMatrix);

        pub const Meta = struct {
            pub const name = "SVGFEConvolveMatrixElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEConvolveMatrix, "in"), null, .{});
        pub const orderX = bridge.accessor(reflect.integer(FEConvolveMatrix, "order", "order x", 3, 0), null, .{});
        pub const orderY = bridge.accessor(reflect.integer(FEConvolveMatrix, "order", "order y", 3, 1), null, .{});
        pub const kernelMatrix = bridge.accessor(reflect.numberList(FEConvolveMatrix, "kernelMatrix"), null, .{});
        pub const divisor = bridge.accessor(reflect.number(FEConvolveMatrix, "divisor", 1), null, .{});
        pub const bias = bridge.accessor(reflect.number(FEConvolveMatrix, "bias", 0), null, .{});
        pub const targetX = bridge.accessor(reflect.integer(FEConvolveMatrix, "targetX", "targetX", 0, 0), null, .{});
        pub const targetY = bridge.accessor(reflect.integer(FEConvolveMatrix, "targetY", "targetY", 0, 0), null, .{});
        pub const edgeMode = bridge.accessor(reflect.enumeration(FEConvolveMatrix, "edgeMode", &.{ .{ "duplicate", 1 }, .{ "wrap", 2 }, .{ "none", 3 } }, 1), null, .{});
        pub const kernelUnitLengthX = bridge.accessor(reflect.pairedNumber(FEConvolveMatrix, "kernelUnitLength", 0, 0), null, .{});
        pub const kernelUnitLengthY = bridge.accessor(reflect.pairedNumber(FEConvolveMatrix, "kernelUnitLength", 0, 1), null, .{});
        pub const preserveAlpha = bridge.accessor(reflect.boolean(FEConvolveMatrix, "preserveAlpha"), null, .{});
        pub const x = bridge.accessor(reflect.length(FEConvolveMatrix, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEConvolveMatrix, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEConvolveMatrix, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEConvolveMatrix, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEConvolveMatrix, "result"), null, .{});
        pub const SVG_EDGEMODE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_EDGEMODE_DUPLICATE = bridge.property(1, .{ .template = true });
        pub const SVG_EDGEMODE_WRAP = bridge.property(2, .{ .template = true });
        pub const SVG_EDGEMODE_NONE = bridge.property(3, .{ .template = true });
    };
};

pub const FEDiffuseLighting = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEDiffuseLighting);

        pub const Meta = struct {
            pub const name = "SVGFEDiffuseLightingElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEDiffuseLighting, "in"), null, .{});
        pub const surfaceScale = bridge.accessor(reflect.number(FEDiffuseLighting, "surfaceScale", 1), null, .{});
        pub const diffuseConstant = bridge.accessor(reflect.number(FEDiffuseLighting, "diffuseConstant", 1), null, .{});
        pub const kernelUnitLengthX = bridge.accessor(reflect.pairedNumber(FEDiffuseLighting, "kernelUnitLength", 0, 0), null, .{});
        pub const kernelUnitLengthY = bridge.accessor(reflect.pairedNumber(FEDiffuseLighting, "kernelUnitLength", 0, 1), null, .{});
        pub const x = bridge.accessor(reflect.length(FEDiffuseLighting, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEDiffuseLighting, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEDiffuseLighting, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEDiffuseLighting, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEDiffuseLighting, "result"), null, .{});
    };
};

pub const FESpecularLighting = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FESpecularLighting);

        pub const Meta = struct {
            pub const name = "SVGFESpecularLightingElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FESpecularLighting, "in"), null, .{});
        pub const surfaceScale = bridge.accessor(reflect.number(FESpecularLighting, "surfaceScale", 1), null, .{});
        pub const specularConstant = bridge.accessor(reflect.number(FESpecularLighting, "specularConstant", 1), null, .{});
        pub const specularExponent = bridge.accessor(reflect.number(FESpecularLighting, "specularExponent", 1), null, .{});
        pub const kernelUnitLengthX = bridge.accessor(reflect.pairedNumber(FESpecularLighting, "kernelUnitLength", 0, 0), null, .{});
        pub const kernelUnitLengthY = bridge.accessor(reflect.pairedNumber(FESpecularLighting, "kernelUnitLength", 0, 1), null, .{});
        pub const x = bridge.accessor(reflect.length(FESpecularLighting, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FESpecularLighting, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FESpecularLighting, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FESpecularLighting, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FESpecularLighting, "result"), null, .{});
    };
};

pub const FEDisplacementMap = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEDisplacementMap);

        pub const Meta = struct {
            pub const name = "SVGFEDisplacementMapElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEDisplacementMap, "in"), null, .{});
        pub const in2 = bridge.accessor(reflect.string(FEDisplacementMap, "in2"), null, .{});
        pub const scale = bridge.accessor(reflect.number(FEDisplacementMap, "scale", 0), null, .{});
        pub const xChannelSelector = bridge.accessor(reflect.enumeration(FEDisplacementMap, "xChannelSelector", &.{ .{ "R", 1 }, .{ "G", 2 }, .{ "B", 3 }, .{ "A", 4 } }, 4), null, .{});
        pub const yChannelSelector = bridge.accessor(reflect.enumeration(FEDisplacementMap, "yChannelSelector", &.{ .{ "R", 1 }, .{ "G", 2 }, .{ "B", 3 }, .{ "A", 4 } }, 4), null, .{});
        pub const x = bridge.accessor(reflect.length(FEDisplacementMap, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEDisplacementMap, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEDisplacementMap, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEDisplacementMap, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEDisplacementMap, "result"), null, .{});
        pub const SVG_CHANNEL_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_CHANNEL_R = bridge.property(1, .{ .template = true });
        pub const SVG_CHANNEL_G = bridge.property(2, .{ .template = true });
        pub const SVG_CHANNEL_B = bridge.property(3, .{ .template = true });
        pub const SVG_CHANNEL_A = bridge.property(4, .{ .template = true });
    };
};

pub const FEDistantLight = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEDistantLight);

        pub const Meta = struct {
            pub const name = "SVGFEDistantLightElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const azimuth = bridge.accessor(reflect.number(FEDistantLight, "azimuth", 0), null, .{});
        pub const elevation = bridge.accessor(reflect.number(FEDistantLight, "elevation", 0), null, .{});
    };
};

pub const FEPointLight = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEPointLight);

        pub const Meta = struct {
            pub const name = "SVGFEPointLightElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(reflect.number(FEPointLight, "x", 0), null, .{});
        pub const y = bridge.accessor(reflect.number(FEPointLight, "y", 0), null, .{});
        pub const z = bridge.accessor(reflect.number(FEPointLight, "z", 0), null, .{});
    };
};

pub const FESpotLight = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FESpotLight);

        pub const Meta = struct {
            pub const name = "SVGFESpotLightElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(reflect.number(FESpotLight, "x", 0), null, .{});
        pub const y = bridge.accessor(reflect.number(FESpotLight, "y", 0), null, .{});
        pub const z = bridge.accessor(reflect.number(FESpotLight, "z", 0), null, .{});
        pub const pointsAtX = bridge.accessor(reflect.number(FESpotLight, "pointsAtX", 0), null, .{});
        pub const pointsAtY = bridge.accessor(reflect.number(FESpotLight, "pointsAtY", 0), null, .{});
        pub const pointsAtZ = bridge.accessor(reflect.number(FESpotLight, "pointsAtZ", 0), null, .{});
        pub const specularExponent = bridge.accessor(reflect.number(FESpotLight, "specularExponent", 1), null, .{});
        pub const limitingConeAngle = bridge.accessor(reflect.number(FESpotLight, "limitingConeAngle", 0), null, .{});
    };
};

pub const FEDropShadow = struct {
    _proto: *Svg,

    fn setStdDeviation(self: *FEDropShadow, x: f64, y: f64, frame: *Frame) !void {
        const text = try std.fmt.allocPrint(frame.call_arena, "{d} {d}", .{ x, y });
        try values.setAttr(reflect.elementOf(self), "stdDeviation", text, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEDropShadow);

        pub const Meta = struct {
            pub const name = "SVGFEDropShadowElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEDropShadow, "in"), null, .{});
        pub const dx = bridge.accessor(reflect.number(FEDropShadow, "dx", 2), null, .{});
        pub const dy = bridge.accessor(reflect.number(FEDropShadow, "dy", 2), null, .{});
        pub const stdDeviationX = bridge.accessor(reflect.pairedNumber(FEDropShadow, "stdDeviation", 2, 0), null, .{});
        pub const stdDeviationY = bridge.accessor(reflect.pairedNumber(FEDropShadow, "stdDeviation", 2, 1), null, .{});
        pub const setStdDeviation = bridge.function(FEDropShadow.setStdDeviation, .{});
        pub const x = bridge.accessor(reflect.length(FEDropShadow, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEDropShadow, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEDropShadow, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEDropShadow, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEDropShadow, "result"), null, .{});
    };
};

pub const FEGaussianBlur = struct {
    _proto: *Svg,

    fn setStdDeviation(self: *FEGaussianBlur, x: f64, y: f64, frame: *Frame) !void {
        const text = try std.fmt.allocPrint(frame.call_arena, "{d} {d}", .{ x, y });
        try values.setAttr(reflect.elementOf(self), "stdDeviation", text, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEGaussianBlur);

        pub const Meta = struct {
            pub const name = "SVGFEGaussianBlurElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEGaussianBlur, "in"), null, .{});
        pub const stdDeviationX = bridge.accessor(reflect.pairedNumber(FEGaussianBlur, "stdDeviation", 0, 0), null, .{});
        pub const stdDeviationY = bridge.accessor(reflect.pairedNumber(FEGaussianBlur, "stdDeviation", 0, 1), null, .{});
        pub const setStdDeviation = bridge.function(FEGaussianBlur.setStdDeviation, .{});
        pub const edgeMode = bridge.accessor(reflect.enumeration(FEGaussianBlur, "edgeMode", &.{ .{ "duplicate", 1 }, .{ "wrap", 2 }, .{ "none", 3 } }, 3), null, .{});
        pub const x = bridge.accessor(reflect.length(FEGaussianBlur, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEGaussianBlur, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEGaussianBlur, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEGaussianBlur, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEGaussianBlur, "result"), null, .{});
        pub const SVG_EDGEMODE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_EDGEMODE_DUPLICATE = bridge.property(1, .{ .template = true });
        pub const SVG_EDGEMODE_WRAP = bridge.property(2, .{ .template = true });
        pub const SVG_EDGEMODE_NONE = bridge.property(3, .{ .template = true });
    };
};

pub const FEFlood = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEFlood);

        pub const Meta = struct {
            pub const name = "SVGFEFloodElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(reflect.length(FEFlood, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEFlood, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEFlood, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEFlood, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEFlood, "result"), null, .{});
    };
};

pub const FEImage = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEImage);

        pub const Meta = struct {
            pub const name = "SVGFEImageElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const href = bridge.accessor(reflect.string(FEImage, "href"), null, .{});
        pub const preserveAspectRatio = bridge.accessor(reflect.preserveAspectRatio(
            FEImage,
        ), null, .{});
        pub const x = bridge.accessor(reflect.length(FEImage, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEImage, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEImage, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEImage, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEImage, "result"), null, .{});
    };
};

pub const FEMerge = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEMerge);

        pub const Meta = struct {
            pub const name = "SVGFEMergeElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(reflect.length(FEMerge, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEMerge, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEMerge, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEMerge, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEMerge, "result"), null, .{});
    };
};

pub const FEMergeNode = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEMergeNode);

        pub const Meta = struct {
            pub const name = "SVGFEMergeNodeElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEMergeNode, "in"), null, .{});
    };
};

pub const FEMorphology = struct {
    _proto: *Svg,

    fn setRadius(self: *FEMorphology, x: f64, y: f64, frame: *Frame) !void {
        const text = try std.fmt.allocPrint(frame.call_arena, "{d} {d}", .{ x, y });
        try values.setAttr(reflect.elementOf(self), "radius", text, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEMorphology);

        pub const Meta = struct {
            pub const name = "SVGFEMorphologyElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEMorphology, "in"), null, .{});
        pub const operator = bridge.accessor(reflect.enumeration(FEMorphology, "operator", &.{ .{ "erode", 1 }, .{ "dilate", 2 } }, 1), null, .{});
        pub const radiusX = bridge.accessor(reflect.pairedNumber(FEMorphology, "radius", 0, 0), null, .{});
        pub const radiusY = bridge.accessor(reflect.pairedNumber(FEMorphology, "radius", 0, 1), null, .{});
        pub const setRadius = bridge.function(FEMorphology.setRadius, .{});
        pub const x = bridge.accessor(reflect.length(FEMorphology, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEMorphology, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEMorphology, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEMorphology, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEMorphology, "result"), null, .{});
        pub const SVG_MORPHOLOGY_OPERATOR_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_MORPHOLOGY_OPERATOR_ERODE = bridge.property(1, .{ .template = true });
        pub const SVG_MORPHOLOGY_OPERATOR_DILATE = bridge.property(2, .{ .template = true });
    };
};

pub const FEOffset = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FEOffset);

        pub const Meta = struct {
            pub const name = "SVGFEOffsetElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FEOffset, "in"), null, .{});
        pub const dx = bridge.accessor(reflect.number(FEOffset, "dx", 0), null, .{});
        pub const dy = bridge.accessor(reflect.number(FEOffset, "dy", 0), null, .{});
        pub const x = bridge.accessor(reflect.length(FEOffset, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FEOffset, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FEOffset, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FEOffset, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FEOffset, "result"), null, .{});
    };
};

pub const FETile = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FETile);

        pub const Meta = struct {
            pub const name = "SVGFETileElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const in1 = bridge.accessor(reflect.string(FETile, "in"), null, .{});
        pub const x = bridge.accessor(reflect.length(FETile, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FETile, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FETile, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FETile, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FETile, "result"), null, .{});
    };
};

pub const FETurbulence = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(FETurbulence);

        pub const Meta = struct {
            pub const name = "SVGFETurbulenceElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseFrequencyX = bridge.accessor(reflect.pairedNumber(FETurbulence, "baseFrequency", 0, 0), null, .{});
        pub const baseFrequencyY = bridge.accessor(reflect.pairedNumber(FETurbulence, "baseFrequency", 0, 1), null, .{});
        pub const numOctaves = bridge.accessor(reflect.integer(FETurbulence, "numOctaves", "numOctaves", 1, 0), null, .{});
        pub const seed = bridge.accessor(reflect.number(FETurbulence, "seed", 0), null, .{});
        pub const stitchTiles = bridge.accessor(reflect.enumeration(FETurbulence, "stitchTiles", &.{ .{ "stitch", 1 }, .{ "noStitch", 2 } }, 2), null, .{});
        pub const @"type" = bridge.accessor(reflect.enumeration(FETurbulence, "type", &.{ .{ "fractalNoise", 1 }, .{ "turbulence", 2 } }, 2), null, .{});
        pub const x = bridge.accessor(reflect.length(FETurbulence, "x", .x, "0%"), null, .{});
        pub const y = bridge.accessor(reflect.length(FETurbulence, "y", .y, "0%"), null, .{});
        pub const width = bridge.accessor(reflect.length(FETurbulence, "width", .x, "100%"), null, .{});
        pub const height = bridge.accessor(reflect.length(FETurbulence, "height", .y, "100%"), null, .{});
        pub const result = bridge.accessor(reflect.string(FETurbulence, "result"), null, .{});
        pub const SVG_TURBULENCE_TYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_TURBULENCE_TYPE_FRACTALNOISE = bridge.property(1, .{ .template = true });
        pub const SVG_TURBULENCE_TYPE_TURBULENCE = bridge.property(2, .{ .template = true });
        pub const SVG_STITCHTYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_STITCHTYPE_STITCH = bridge.property(1, .{ .template = true });
        pub const SVG_STITCHTYPE_NOSTITCH = bridge.property(2, .{ .template = true });
    };
};

pub const Animation = struct {
    _proto: *Svg,

    fn getTargetElement(self: *Animation, frame: *Frame) ?*Element {
        const element = reflect.elementOf(self);
        const href = values.attr(element, "href") orelse values.attr(element, "xlink:href") orelse
            return element.asNode().parentElement();
        if (href.len < 2 or href[0] != '#') return null;
        const owner = element.asNode().ownerFrame(frame);
        return owner.document.getElementById(href[1..], owner);
    }

    fn getStartTime(_: *Animation) !f64 {
        return error.InvalidStateError;
    }

    fn getCurrentTime(_: *Animation) f64 {
        return 0;
    }

    /// `dur` in seconds; an indefinite duration has none to report.
    fn getSimpleDuration(self: *Animation) !f64 {
        const text = values.trim(values.attr(reflect.elementOf(self), "dur") orelse return error.NotSupported);
        var s: geometry.Scanner = .{ .input = text };
        const value = s.number() orelse return error.NotSupported;
        const unit = text[s.pos..];
        const scale: f64 = if (unit.len == 0 or std.mem.eql(u8, unit, "s"))
            1
        else if (std.mem.eql(u8, unit, "ms"))
            0.001
        else if (std.mem.eql(u8, unit, "min"))
            60
        else if (std.mem.eql(u8, unit, "h"))
            3600
        else
            return error.NotSupported;
        return value * scale;
    }

    fn begin(_: *Animation) void {}
    fn beginAt(_: *Animation, _: f64) void {}

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Animation);

        pub const Meta = struct {
            pub const name = "SVGAnimationElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const targetElement = bridge.accessor(Animation.getTargetElement, null, .{});
        pub const requiredExtensions = bridge.accessor(reflect.stringList(Animation, "requiredExtensions", ' '), null, .{});
        pub const systemLanguage = bridge.accessor(reflect.stringList(Animation, "systemLanguage", ','), null, .{});
        pub const getStartTime = bridge.function(Animation.getStartTime, .{ .dom_exception = true });
        pub const getCurrentTime = bridge.function(Animation.getCurrentTime, .{});
        pub const getSimpleDuration = bridge.function(Animation.getSimpleDuration, .{ .dom_exception = true });
        pub const beginElement = bridge.function(Animation.begin, .{});
        pub const beginElementAt = bridge.function(Animation.beginAt, .{});
        pub const endElement = bridge.function(Animation.begin, .{});
        pub const endElementAt = bridge.function(Animation.beginAt, .{});
    };
};

pub const Animate = struct {
    _proto: *Animation,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Animate);

        pub const Meta = struct {
            pub const name = "SVGAnimateElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const Set = struct {
    _proto: *Animation,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Set);

        pub const Meta = struct {
            pub const name = "SVGSetElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const AnimateMotion = struct {
    _proto: *Animation,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimateMotion);

        pub const Meta = struct {
            pub const name = "SVGAnimateMotionElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const AnimateTransform = struct {
    _proto: *Animation,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimateTransform);

        pub const Meta = struct {
            pub const name = "SVGAnimateTransformElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};

pub const MPath = struct {
    _proto: *Svg,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MPath);

        pub const Meta = struct {
            pub const name = "SVGMPathElement";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const href = bridge.accessor(reflect.string(MPath, "href"), null, .{});
    };
};

const blend_modes = [_]Keyword{
    .{ "normal", 1 },     .{ "multiply", 2 },    .{ "screen", 3 },      .{ "darken", 4 },
    .{ "lighten", 5 },    .{ "overlay", 6 },     .{ "color-dodge", 7 }, .{ "color-burn", 8 },
    .{ "hard-light", 9 }, .{ "soft-light", 10 }, .{ "difference", 11 }, .{ "exclusion", 12 },
    .{ "hue", 13 },       .{ "saturation", 14 }, .{ "color", 15 },      .{ "luminosity", 16 },
};

fn typeAccessor(comptime T: type) type {
    return struct {
        fn get(self: *T) []const u8 {
            return values.attr(reflect.elementOf(self), "type") orelse "";
        }

        fn set(self: *T, value: []const u8, frame: *Frame) !void {
            try values.setAttr(reflect.elementOf(self), "type", value, frame);
        }
    };
}

pub const all = [_]type{
    G,
    Defs,
    Switch,
    Use,
    Image,
    ForeignObject,
    Symbol,
    Circle,
    Ellipse,
    Line,
    Path,
    Polygon,
    Polyline,
    TextContent,
    TextPositioning,
    Text,
    TSpan,
    TextPath,
    Gradient,
    LinearGradient,
    RadialGradient,
    Stop,
    Pattern,
    Marker,
    ClipPath,
    Mask,
    View,
    Title,
    Desc,
    Metadata,
    Script,
    Style,
    Filter,
    FEBlend,
    FEColorMatrix,
    FEComponentTransfer,
    TransferFunction,
    FEFuncR,
    FEFuncG,
    FEFuncB,
    FEFuncA,
    FEComposite,
    FEConvolveMatrix,
    FEDiffuseLighting,
    FESpecularLighting,
    FEDisplacementMap,
    FEDistantLight,
    FEPointLight,
    FESpotLight,
    FEDropShadow,
    FEGaussianBlur,
    FEFlood,
    FEImage,
    FEMerge,
    FEMergeNode,
    FEMorphology,
    FEOffset,
    FETile,
    FETurbulence,
    Animation,
    Animate,
    Set,
    AnimateMotion,
    AnimateTransform,
    MPath,
};
