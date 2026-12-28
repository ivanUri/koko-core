// The SVG DOM value types. A value is either detached (created by script) or a
// view of one attribute, in which case every read parses the attribute and
// every write replaces it.
// https://svgwg.org/svg2-draft/types.html

const std = @import("std");
const js = @import("../../../js/js.zig");
const String = @import("../../../../support/string.zig").String;

const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const DOMMatrix = @import("../dom/DOMMatrix.zig");
const Matrix = @import("../dom/DOMMatrixReadOnly.zig");
const cache = @import("cache.zig");
const geometry = @import("geometry.zig");

/// Lets an item that belongs to a list rewrite the list's attribute.
pub const Hook = struct {
    ctx: *anyopaque,
    commit: *const fn (*anyopaque, *Frame) anyerror!void,

    pub fn run(self: Hook, frame: *Frame) !void {
        return self.commit(self.ctx, frame);
    }
};

pub fn attr(element: *const Element, name: []const u8) ?[]const u8 {
    return element.getAttributeSafe(String.wrap(name));
}

pub fn setAttr(element: *Element, name: []const u8, value: []const u8, frame: *Frame) !void {
    try element.setAttributeSafe(String.wrap(name), String.wrap(value), element.asNode().ownerFrame(frame));
}

pub fn formatNumber(value: f64, frame: *Frame) ![]const u8 {
    return std.fmt.allocPrint(frame.call_arena, "{d}", .{value});
}

pub fn trim(value: []const u8) []const u8 {
    return std.mem.trim(u8, value, " \t\r\n\x0c");
}

pub fn parseNumber(value: []const u8) ?f64 {
    var s: geometry.Scanner = .{ .input = value };
    const number = s.number() orelse return null;
    return if (s.done()) number else null;
}

// ---- Lengths ---------------------------------------------------------------

/// The viewport dimension a percentage refers to.
pub const Axis = enum { x, y, other };

pub const Unit = enum(u16) {
    unknown = 0,
    number = 1,
    percentage = 2,
    ems = 3,
    exs = 4,
    px = 5,
    cm = 6,
    mm = 7,
    in = 8,
    pt = 9,
    pc = 10,

    pub fn suffix(self: Unit) []const u8 {
        return switch (self) {
            .unknown, .number => "",
            .percentage => "%",
            .ems => "em",
            .exs => "ex",
            .px => "px",
            .cm => "cm",
            .mm => "mm",
            .in => "in",
            .pt => "pt",
            .pc => "pc",
        };
    }
};

pub const Quantity = struct {
    value: f64 = 0,
    unit: Unit = .number,

    pub fn parse(text: []const u8) ?Quantity {
        var s: geometry.Scanner = .{ .input = trim(text) };
        const value = s.number() orelse return null;
        const rest = s.input[s.pos..];
        if (rest.len == 0) return .{ .value = value };
        for (std.enums.values(Unit)) |unit| {
            if (unit.suffix().len > 0 and std.ascii.eqlIgnoreCase(rest, unit.suffix())) {
                return .{ .value = value, .unit = unit };
            }
        }
        return null;
    }
};

fn fontSize(element: ?*Element) f64 {
    var current = element;
    while (current) |el| : (current = el.asNode().parentElement()) {
        const text = attr(el, "font-size") orelse continue;
        const quantity = Quantity.parse(text) orelse continue;
        if (quantity.unit == .number or quantity.unit == .px) return quantity.value;
    }
    return 16;
}

/// The size of the nearest ancestor `<svg>` viewport.
fn viewport(element: *Element, frame: *Frame) geometry.Box {
    var current = element.asNode().parentElement();
    while (current) |el| : (current = el.asNode().parentElement()) {
        if (!std.mem.eql(u8, el.getLocalName(), "svg")) continue;
        if (attr(el, "viewBox")) |text| {
            if (parseBox(text)) |box| return box;
        }
        const rect = el.getBoundingClientRect(el.asNode().ownerFrame(frame));
        return .{ .width = rect.getWidth(), .height = rect.getHeight() };
    }
    return .{};
}

/// User units (CSS px) per one of `unit`.
fn unitScale(unit: Unit, element: ?*Element, axis: Axis, frame: *Frame) f64 {
    return switch (unit) {
        .unknown, .number, .px => 1,
        .cm => 96.0 / 2.54,
        .mm => 96.0 / 25.4,
        .in => 96,
        .pt => 96.0 / 72.0,
        .pc => 16,
        .ems => fontSize(element),
        .exs => fontSize(element) / 2,
        .percentage => blk: {
            const el = element orelse break :blk 0;
            const box = viewport(el, frame);
            const reference = switch (axis) {
                .x => box.width,
                .y => box.height,
                .other => std.math.hypot(box.width, box.height) / std.math.sqrt2,
            };
            break :blk reference / 100;
        },
    };
}

/// The user-unit value of a length attribute.
pub fn lengthAttribute(element: *Element, name: []const u8, axis: Axis, default: []const u8, frame: *Frame) f64 {
    const quantity = Quantity.parse(attr(element, name) orelse default) orelse
        Quantity.parse(default) orelse return 0;
    return quantity.value * unitScale(quantity.unit, element, axis, frame);
}

pub const Length = struct {
    _element: ?*Element = null,
    _attr: []const u8 = "",
    _default: []const u8 = "0",
    _axis: Axis = .other,
    _detached: Quantity = .{},
    /// What percentages and font units resolve against for a list item.
    _context: ?*Element = null,
    _read_only: bool = false,
    _hook: ?Hook = null,

    pub fn quantity(self: *const Length) Quantity {
        const element = self._element orelse return self._detached;
        const text = attr(element, self._attr) orelse self._default;
        return Quantity.parse(text) orelse Quantity.parse(self._default) orelse .{};
    }

    fn store(self: *Length, value: Quantity, frame: *Frame) !void {
        if (self._read_only) return error.NoModificationAllowed;
        if (self._element) |element| {
            const text = try std.fmt.allocPrint(frame.call_arena, "{d}{s}", .{ value.value, value.unit.suffix() });
            return setAttr(element, self._attr, text, frame);
        }
        self._detached = value;
        if (self._hook) |hook| try hook.run(frame);
    }

    pub fn getUnitType(self: *const Length) u16 {
        return @backingInt(self.quantity().unit);
    }

    pub fn getValue(self: *const Length, frame: *Frame) f64 {
        const q = self.quantity();
        return q.value * unitScale(q.unit, self._element orelse self._context, self._axis, frame);
    }

    pub fn setValue(self: *Length, value: f64, frame: *Frame) !void {
        const unit = self.quantity().unit;
        const scale = unitScale(unit, self._element orelse self._context, self._axis, frame);
        if (scale == 0) return error.NotSupported;
        try self.store(.{ .value = value / scale, .unit = unit }, frame);
    }

    pub fn getValueInSpecifiedUnits(self: *const Length) f64 {
        return self.quantity().value;
    }

    pub fn setValueInSpecifiedUnits(self: *Length, value: f64, frame: *Frame) !void {
        try self.store(.{ .value = value, .unit = self.quantity().unit }, frame);
    }

    pub fn getValueAsString(self: *const Length, frame: *Frame) ![]const u8 {
        const q = self.quantity();
        return std.fmt.allocPrint(frame.call_arena, "{d}{s}", .{ q.value, q.unit.suffix() });
    }

    pub fn setValueAsString(self: *Length, text: []const u8, frame: *Frame) !void {
        const q = Quantity.parse(text) orelse return error.SyntaxError;
        try self.store(q, frame);
    }

    pub fn newValueSpecifiedUnits(self: *Length, unit_type: u16, value: f64, frame: *Frame) !void {
        const unit = std.enums.fromInt(Unit, unit_type) orelse return error.NotSupported;
        if (unit == .unknown) return error.NotSupported;
        try self.store(.{ .value = value, .unit = unit }, frame);
    }

    pub fn convertToSpecifiedUnits(self: *Length, unit_type: u16, frame: *Frame) !void {
        const unit = std.enums.fromInt(Unit, unit_type) orelse return error.NotSupported;
        if (unit == .unknown) return error.NotSupported;
        const user = self.getValue(frame);
        const scale = unitScale(unit, self._element orelse self._context, self._axis, frame);
        if (scale == 0) return error.NotSupported;
        try self.store(.{ .value = user / scale, .unit = unit }, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Length);

        pub const Meta = struct {
            pub const name = "SVGLength";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const unitType = bridge.accessor(Length.getUnitType, null, .{});
        pub const value = bridge.accessor(Length.getValue, Length.setValue, .{ .dom_exception = true });
        pub const valueInSpecifiedUnits = bridge.accessor(Length.getValueInSpecifiedUnits, Length.setValueInSpecifiedUnits, .{ .dom_exception = true });
        pub const valueAsString = bridge.accessor(Length.getValueAsString, Length.setValueAsString, .{ .dom_exception = true });
        pub const newValueSpecifiedUnits = bridge.function(Length.newValueSpecifiedUnits, .{ .dom_exception = true });
        pub const convertToSpecifiedUnits = bridge.function(Length.convertToSpecifiedUnits, .{ .dom_exception = true });

        pub const SVG_LENGTHTYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_LENGTHTYPE_NUMBER = bridge.property(1, .{ .template = true });
        pub const SVG_LENGTHTYPE_PERCENTAGE = bridge.property(2, .{ .template = true });
        pub const SVG_LENGTHTYPE_EMS = bridge.property(3, .{ .template = true });
        pub const SVG_LENGTHTYPE_EXS = bridge.property(4, .{ .template = true });
        pub const SVG_LENGTHTYPE_PX = bridge.property(5, .{ .template = true });
        pub const SVG_LENGTHTYPE_CM = bridge.property(6, .{ .template = true });
        pub const SVG_LENGTHTYPE_MM = bridge.property(7, .{ .template = true });
        pub const SVG_LENGTHTYPE_IN = bridge.property(8, .{ .template = true });
        pub const SVG_LENGTHTYPE_PT = bridge.property(9, .{ .template = true });
        pub const SVG_LENGTHTYPE_PC = bridge.property(10, .{ .template = true });
    };
};

pub const AnimatedLength = struct {
    _base: *Length,
    _anim: *Length,

    pub fn of(element: *Element, comptime name: []const u8, axis: Axis, comptime default: []const u8, frame: *Frame) !*AnimatedLength {
        var value: Length = .{ ._element = element, ._attr = name, ._default = default, ._axis = axis };
        const base = try cache.get(Length, element, name, value, frame);
        value._read_only = true;
        const anim = try cache.get(Length, element, name ++ " anim", value, frame);
        return cache.get(AnimatedLength, element, name, .{ ._base = base, ._anim = anim }, frame);
    }

    fn getBaseVal(self: *const AnimatedLength) *Length {
        return self._base;
    }

    fn getAnimVal(self: *const AnimatedLength) *Length {
        return self._anim;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedLength);

        pub const Meta = struct {
            pub const name = "SVGAnimatedLength";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(getBaseVal, null, .{});
        pub const animVal = bridge.accessor(getAnimVal, null, .{});
    };
};

// ---- Primitive animated values ---------------------------------------------
// There is no SMIL timeline, so animVal always equals baseVal.

pub const AnimatedNumber = struct {
    _element: *Element,
    _attr: []const u8,
    _default: f64 = 0,
    /// Position in a "x y" pair such as `stdDeviation`.
    _index: u1 = 0,
    /// Percentages are accepted and read as fractions, as for `stop.offset`.
    _percentage: bool = false,

    fn component(self: *const AnimatedNumber, index: u1) ?f64 {
        const text = attr(self._element, self._attr) orelse return null;
        var s: geometry.Scanner = .{ .input = text };
        const first = s.number() orelse return null;
        if (self._percentage and s.pos < text.len and text[s.pos] == '%') return first / 100;
        if (index == 0) return first;
        return s.number() orelse first;
    }

    pub fn getBaseVal(self: *const AnimatedNumber) f64 {
        return self.component(self._index) orelse self._default;
    }

    pub fn setBaseVal(self: *AnimatedNumber, value: f64, frame: *Frame) !void {
        const paired = std.mem.eql(u8, self._attr, "stdDeviation") or
            std.mem.eql(u8, self._attr, "kernelUnitLength") or
            std.mem.eql(u8, self._attr, "radius");
        if (!paired) return setAttr(self._element, self._attr, try formatNumber(value, frame), frame);
        var pair = [2]f64{ self.component(0) orelse self._default, self.component(1) orelse self._default };
        pair[self._index] = value;
        const text = try std.fmt.allocPrint(frame.call_arena, "{d} {d}", .{ pair[0], pair[1] });
        try setAttr(self._element, self._attr, text, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedNumber);

        pub const Meta = struct {
            pub const name = "SVGAnimatedNumber";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(AnimatedNumber.getBaseVal, AnimatedNumber.setBaseVal, .{});
        pub const animVal = bridge.accessor(AnimatedNumber.getBaseVal, null, .{});
    };
};

pub const AnimatedInteger = struct {
    _element: *Element,
    _attr: []const u8,
    _default: i32 = 0,
    _index: u1 = 0,

    fn component(self: *const AnimatedInteger, index: u1) i32 {
        const text = attr(self._element, self._attr) orelse return self._default;
        var s: geometry.Scanner = .{ .input = text };
        const first = s.number() orelse return self._default;
        const value = if (index == 0) first else s.number() orelse first;
        return std.math.lossyCast(i32, value);
    }

    pub fn getBaseVal(self: *const AnimatedInteger) i32 {
        return self.component(self._index);
    }

    pub fn setBaseVal(self: *AnimatedInteger, value: i32, frame: *Frame) !void {
        const text = if (std.mem.eql(u8, self._attr, "order")) blk: {
            var pair = [2]i32{ self.component(0), self.component(1) };
            pair[self._index] = value;
            break :blk try std.fmt.allocPrint(frame.call_arena, "{d} {d}", .{ pair[0], pair[1] });
        } else try std.fmt.allocPrint(frame.call_arena, "{d}", .{value});
        try setAttr(self._element, self._attr, text, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedInteger);

        pub const Meta = struct {
            pub const name = "SVGAnimatedInteger";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(AnimatedInteger.getBaseVal, AnimatedInteger.setBaseVal, .{});
        pub const animVal = bridge.accessor(AnimatedInteger.getBaseVal, null, .{});
    };
};

pub const AnimatedBoolean = struct {
    _element: *Element,
    _attr: []const u8,

    pub fn getBaseVal(self: *const AnimatedBoolean) bool {
        return std.mem.eql(u8, attr(self._element, self._attr) orelse "", "true");
    }

    pub fn setBaseVal(self: *AnimatedBoolean, value: bool, frame: *Frame) !void {
        try setAttr(self._element, self._attr, if (value) "true" else "false", frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedBoolean);

        pub const Meta = struct {
            pub const name = "SVGAnimatedBoolean";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(AnimatedBoolean.getBaseVal, AnimatedBoolean.setBaseVal, .{});
        pub const animVal = bridge.accessor(AnimatedBoolean.getBaseVal, null, .{});
    };
};

pub const Keyword = struct { []const u8, u16 };

pub const AnimatedEnumeration = struct {
    _element: *Element,
    _attr: []const u8,
    _keywords: []const Keyword,
    _default: u16,

    pub fn getBaseVal(self: *const AnimatedEnumeration) u16 {
        const text = attr(self._element, self._attr) orelse return self._default;
        for (self._keywords) |keyword| {
            if (std.mem.eql(u8, text, keyword[0])) return keyword[1];
        }
        return self._default;
    }

    pub fn setBaseVal(self: *AnimatedEnumeration, value: u16, frame: *Frame) !void {
        for (self._keywords) |keyword| {
            if (keyword[1] == value) return setAttr(self._element, self._attr, keyword[0], frame);
        }
        return error.TypeError;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedEnumeration);

        pub const Meta = struct {
            pub const name = "SVGAnimatedEnumeration";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(AnimatedEnumeration.getBaseVal, AnimatedEnumeration.setBaseVal, .{ .dom_exception = true });
        pub const animVal = bridge.accessor(AnimatedEnumeration.getBaseVal, null, .{});
    };
};

// ---- Angles ----------------------------------------------------------------

pub const Angle = struct {
    _element: ?*Element = null,
    _attr: []const u8 = "",
    _detached_value: f64 = 0,
    _detached_unit: u16 = 1,
    _read_only: bool = false,

    const Parsed = struct { value: f64 = 0, unit: u16 = 1 };

    fn suffix(unit: u16) []const u8 {
        return switch (unit) {
            2 => "deg",
            3 => "rad",
            4 => "grad",
            else => "",
        };
    }

    fn parse(text: []const u8) ?Parsed {
        var s: geometry.Scanner = .{ .input = trim(text) };
        const value = s.number() orelse return null;
        const rest = s.input[s.pos..];
        if (rest.len == 0) return .{ .value = value };
        for ([_]u16{ 2, 3, 4 }) |unit| {
            if (std.ascii.eqlIgnoreCase(rest, suffix(unit))) return .{ .value = value, .unit = unit };
        }
        return null;
    }

    fn degreesPer(unit: u16) f64 {
        return switch (unit) {
            3 => 180.0 / std.math.pi,
            4 => 0.9,
            else => 1,
        };
    }

    fn read(self: *const Angle) Parsed {
        const element = self._element orelse return .{ .value = self._detached_value, .unit = self._detached_unit };
        return parse(attr(element, self._attr) orelse "0") orelse .{};
    }

    fn store(self: *Angle, value: f64, unit: u16, frame: *Frame) !void {
        if (self._read_only) return error.NoModificationAllowed;
        if (self._element) |element| {
            const text = try std.fmt.allocPrint(frame.call_arena, "{d}{s}", .{ value, suffix(unit) });
            return setAttr(element, self._attr, text, frame);
        }
        self._detached_value = value;
        self._detached_unit = unit;
    }

    pub fn getUnitType(self: *const Angle) u16 {
        return self.read().unit;
    }

    /// In degrees.
    pub fn getValue(self: *const Angle) f64 {
        const parsed = self.read();
        return parsed.value * degreesPer(parsed.unit);
    }

    pub fn setValue(self: *Angle, value: f64, frame: *Frame) !void {
        const unit = self.read().unit;
        try self.store(value / degreesPer(unit), unit, frame);
    }

    pub fn getValueInSpecifiedUnits(self: *const Angle) f64 {
        return self.read().value;
    }

    pub fn setValueInSpecifiedUnits(self: *Angle, value: f64, frame: *Frame) !void {
        try self.store(value, self.read().unit, frame);
    }

    pub fn getValueAsString(self: *const Angle, frame: *Frame) ![]const u8 {
        const parsed = self.read();
        return std.fmt.allocPrint(frame.call_arena, "{d}{s}", .{ parsed.value, suffix(parsed.unit) });
    }

    pub fn setValueAsString(self: *Angle, text: []const u8, frame: *Frame) !void {
        const parsed = parse(text) orelse return error.SyntaxError;
        try self.store(parsed.value, parsed.unit, frame);
    }

    pub fn newValueSpecifiedUnits(self: *Angle, unit: u16, value: f64, frame: *Frame) !void {
        if (unit < 1 or unit > 4) return error.NotSupported;
        try self.store(value, unit, frame);
    }

    pub fn convertToSpecifiedUnits(self: *Angle, unit: u16, frame: *Frame) !void {
        if (unit < 1 or unit > 4) return error.NotSupported;
        try self.store(self.getValue() / degreesPer(unit), unit, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Angle);

        pub const Meta = struct {
            pub const name = "SVGAngle";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const unitType = bridge.accessor(Angle.getUnitType, null, .{});
        pub const value = bridge.accessor(Angle.getValue, Angle.setValue, .{ .dom_exception = true });
        pub const valueInSpecifiedUnits = bridge.accessor(Angle.getValueInSpecifiedUnits, Angle.setValueInSpecifiedUnits, .{ .dom_exception = true });
        pub const valueAsString = bridge.accessor(Angle.getValueAsString, Angle.setValueAsString, .{ .dom_exception = true });
        pub const newValueSpecifiedUnits = bridge.function(Angle.newValueSpecifiedUnits, .{ .dom_exception = true });
        pub const convertToSpecifiedUnits = bridge.function(Angle.convertToSpecifiedUnits, .{ .dom_exception = true });

        pub const SVG_ANGLETYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_ANGLETYPE_UNSPECIFIED = bridge.property(1, .{ .template = true });
        pub const SVG_ANGLETYPE_DEG = bridge.property(2, .{ .template = true });
        pub const SVG_ANGLETYPE_RAD = bridge.property(3, .{ .template = true });
        pub const SVG_ANGLETYPE_GRAD = bridge.property(4, .{ .template = true });
    };
};

pub const AnimatedAngle = struct {
    _base: *Angle,
    _anim: *Angle,

    pub fn of(element: *Element, comptime name: []const u8, frame: *Frame) !*AnimatedAngle {
        var value: Angle = .{ ._element = element, ._attr = name };
        const base = try cache.get(Angle, element, name, value, frame);
        value._read_only = true;
        const anim = try cache.get(Angle, element, name ++ " anim", value, frame);
        return cache.get(AnimatedAngle, element, name, .{ ._base = base, ._anim = anim }, frame);
    }

    fn getBaseVal(self: *const AnimatedAngle) *Angle {
        return self._base;
    }

    fn getAnimVal(self: *const AnimatedAngle) *Angle {
        return self._anim;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedAngle);

        pub const Meta = struct {
            pub const name = "SVGAnimatedAngle";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(getBaseVal, null, .{});
        pub const animVal = bridge.accessor(getAnimVal, null, .{});
    };
};

// ---- preserveAspectRatio and viewBox ---------------------------------------

const align_names = [_][]const u8{
    "none",     "xMinYMin", "xMidYMin", "xMaxYMin", "xMinYMid",
    "xMidYMid", "xMaxYMid", "xMinYMax", "xMidYMax", "xMaxYMax",
};

pub const Ratio = struct {
    /// SVG_PRESERVEASPECTRATIO_*: 1 is "none", 6 is "xMidYMid".
    alignment: u16 = 6,
    /// 1 is "meet", 2 is "slice".
    meet_or_slice: u16 = 1,

    pub fn parse(text: []const u8) Ratio {
        var result: Ratio = .{};
        var it = std.mem.tokenizeAny(u8, text, " \t\r\n");
        var token = it.next() orelse return result;
        if (std.mem.eql(u8, token, "defer")) token = it.next() orelse return result;
        for (align_names, 1..) |name, i| {
            if (std.mem.eql(u8, token, name)) result.alignment = @intCast(i);
        }
        if (it.next()) |second| {
            if (std.mem.eql(u8, second, "slice")) result.meet_or_slice = 2;
        }
        return result;
    }

    /// The transform from `box` (the viewBox) onto a `width` x `height` viewport.
    pub fn transform(self: Ratio, box: geometry.Box, width: f64, height: f64) geometry.Affine {
        if (box.width <= 0 or box.height <= 0 or width <= 0 or height <= 0) return .{};
        var sx = width / box.width;
        var sy = height / box.height;
        var x: f64 = 0;
        var y: f64 = 0;
        if (self.alignment != 1) {
            const s = if (self.meet_or_slice == 2) @max(sx, sy) else @min(sx, sy);
            sx = s;
            sy = s;
            const slot = self.alignment - 2;
            x = (width - box.width * s) * @as(f64, @floatFromInt(slot % 3)) / 2;
            y = (height - box.height * s) * @as(f64, @floatFromInt(slot / 3)) / 2;
        }
        return .{ .a = sx, .d = sy, .e = x - box.x * sx, .f = y - box.y * sy };
    }
};

pub const PreserveAspectRatio = struct {
    _element: *Element,
    _read_only: bool = false,

    fn read(self: *const PreserveAspectRatio) Ratio {
        return Ratio.parse(attr(self._element, "preserveAspectRatio") orelse "");
    }

    fn store(self: *PreserveAspectRatio, value: Ratio, frame: *Frame) !void {
        if (self._read_only) return error.NoModificationAllowed;
        const name = align_names[value.alignment - 1];
        const text = if (value.alignment == 1)
            name
        else
            try std.fmt.allocPrint(frame.call_arena, "{s} {s}", .{ name, if (value.meet_or_slice == 2) "slice" else "meet" });
        try setAttr(self._element, "preserveAspectRatio", text, frame);
    }

    pub fn getAlign(self: *const PreserveAspectRatio) u16 {
        return self.read().alignment;
    }

    pub fn setAlign(self: *PreserveAspectRatio, value: u16, frame: *Frame) !void {
        if (value < 1 or value > align_names.len) return error.NotSupported;
        var ratio = self.read();
        ratio.alignment = value;
        try self.store(ratio, frame);
    }

    pub fn getMeetOrSlice(self: *const PreserveAspectRatio) u16 {
        return self.read().meet_or_slice;
    }

    pub fn setMeetOrSlice(self: *PreserveAspectRatio, value: u16, frame: *Frame) !void {
        if (value < 1 or value > 2) return error.NotSupported;
        var ratio = self.read();
        ratio.meet_or_slice = value;
        try self.store(ratio, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(PreserveAspectRatio);

        pub const Meta = struct {
            pub const name = "SVGPreserveAspectRatio";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const @"align" = bridge.accessor(PreserveAspectRatio.getAlign, PreserveAspectRatio.setAlign, .{ .dom_exception = true });
        pub const meetOrSlice = bridge.accessor(PreserveAspectRatio.getMeetOrSlice, PreserveAspectRatio.setMeetOrSlice, .{ .dom_exception = true });

        pub const SVG_PRESERVEASPECTRATIO_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_NONE = bridge.property(1, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMINYMIN = bridge.property(2, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMIDYMIN = bridge.property(3, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMAXYMIN = bridge.property(4, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMINYMID = bridge.property(5, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMIDYMID = bridge.property(6, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMAXYMID = bridge.property(7, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMINYMAX = bridge.property(8, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMIDYMAX = bridge.property(9, .{ .template = true });
        pub const SVG_PRESERVEASPECTRATIO_XMAXYMAX = bridge.property(10, .{ .template = true });
        pub const SVG_MEETORSLICE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_MEETORSLICE_MEET = bridge.property(1, .{ .template = true });
        pub const SVG_MEETORSLICE_SLICE = bridge.property(2, .{ .template = true });
    };
};

pub const AnimatedPreserveAspectRatio = struct {
    _base: *PreserveAspectRatio,
    _anim: *PreserveAspectRatio,

    pub fn of(element: *Element, frame: *Frame) !*AnimatedPreserveAspectRatio {
        const base = try cache.get(PreserveAspectRatio, element, "par", .{ ._element = element }, frame);
        const anim = try cache.get(PreserveAspectRatio, element, "par anim", .{ ._element = element, ._read_only = true }, frame);
        return cache.get(AnimatedPreserveAspectRatio, element, "par", .{ ._base = base, ._anim = anim }, frame);
    }

    fn getBaseVal(self: *const AnimatedPreserveAspectRatio) *PreserveAspectRatio {
        return self._base;
    }

    fn getAnimVal(self: *const AnimatedPreserveAspectRatio) *PreserveAspectRatio {
        return self._anim;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedPreserveAspectRatio);

        pub const Meta = struct {
            pub const name = "SVGAnimatedPreserveAspectRatio";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(getBaseVal, null, .{});
        pub const animVal = bridge.accessor(getAnimVal, null, .{});
    };
};

pub fn parseBox(text: []const u8) ?geometry.Box {
    var s: geometry.Scanner = .{ .input = text };
    var v: [4]f64 = undefined;
    for (&v) |*out| out.* = s.number() orelse return null;
    if (v[2] < 0 or v[3] < 0) return null;
    return .{ .x = v[0], .y = v[1], .width = v[2], .height = v[3] };
}

const SVGRect = @import("../dom/SVGRect.zig");

pub const AnimatedRect = struct {
    _element: *Element,
    _base: *SVGRect,

    pub fn of(element: *Element, frame: *Frame) !*AnimatedRect {
        const key_value: AnimatedRect = .{ ._element = element, ._base = undefined };
        const self = try cache.get(AnimatedRect, element, "viewBox", key_value, frame);
        const rect = try cache.get(SVGRectSlot, element, "viewBox", .{}, frame);
        if (rect.rect == null) {
            rect.rect = try SVGRect.init(0, 0, 0, 0, frame);
            rect.rect.?._element = element;
        }
        self._base = rect.rect.?;
        return self;
    }

    const SVGRectSlot = struct { rect: ?*SVGRect = null };

    /// Null while the element has no valid viewBox.
    fn getBaseVal(self: *const AnimatedRect) ?*SVGRect {
        if (parseBox(attr(self._element, "viewBox") orelse "") == null) return null;
        return self._base;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimatedRect);

        pub const Meta = struct {
            pub const name = "SVGAnimatedRect";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const baseVal = bridge.accessor(getBaseVal, null, .{});
        pub const animVal = bridge.accessor(getBaseVal, null, .{});
    };
};

// ---- Points, matrices and transforms ---------------------------------------

pub fn toDOMMatrix(m: geometry.Affine, frame: *Frame) !*DOMMatrix {
    const values: [16]f64 = .{
        m.a, m.b, 0, 0,
        m.c, m.d, 0, 0,
        0,   0,   1, 0,
        m.e, m.f, 0, 1,
    };
    return DOMMatrix.create(values, true, frame._page);
}

pub fn affineFromInit(init_: ?Matrix.DOMMatrixInit) !geometry.Affine {
    const m = (try Matrix.fixupDict(init_ orelse .{})).m;
    return .{ .a = m[0], .b = m[1], .c = m[4], .d = m[5], .e = m[12], .f = m[13] };
}

pub const Point = struct {
    _x: f64 = 0,
    _y: f64 = 0,
    _read_only: bool = false,
    _hook: ?Hook = null,

    pub fn init(x: f64, y: f64, frame: *Frame) !*Point {
        return frame._factory.create(Point{ ._x = x, ._y = y });
    }

    pub fn getX(self: *const Point) f64 {
        return self._x;
    }

    pub fn getY(self: *const Point) f64 {
        return self._y;
    }

    pub fn setX(self: *Point, value: f64, frame: *Frame) !void {
        if (self._read_only) return error.NoModificationAllowed;
        self._x = value;
        if (self._hook) |hook| try hook.run(frame);
    }

    pub fn setY(self: *Point, value: f64, frame: *Frame) !void {
        if (self._read_only) return error.NoModificationAllowed;
        self._y = value;
        if (self._hook) |hook| try hook.run(frame);
    }

    pub fn matrixTransform(self: *const Point, matrix_: ?Matrix.DOMMatrixInit, frame: *Frame) !*Point {
        const p = (try affineFromInit(matrix_)).apply(.{ .x = self._x, .y = self._y });
        return Point.init(p.x, p.y, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Point);

        pub const Meta = struct {
            pub const name = "SVGPoint";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const x = bridge.accessor(Point.getX, Point.setX, .{ .dom_exception = true });
        pub const y = bridge.accessor(Point.getY, Point.setY, .{ .dom_exception = true });
        pub const matrixTransform = bridge.function(Point.matrixTransform, .{});
    };
};

pub const Transform = struct {
    _item: geometry.TransformItem = .{},
    _read_only: bool = false,
    _hook: ?Hook = null,

    pub fn create(item: geometry.TransformItem, frame: *Frame) !*Transform {
        return frame._factory.create(Transform{ ._item = item });
    }

    fn store(self: *Transform, item: geometry.TransformItem, frame: *Frame) !void {
        if (self._read_only) return error.NoModificationAllowed;
        self._item = item;
        if (self._hook) |hook| try hook.run(frame);
    }

    pub fn getType(self: *const Transform) u16 {
        return @backingInt(self._item.kind);
    }

    pub fn getAngle(self: *const Transform) f64 {
        return self._item.angle;
    }

    /// A snapshot: assign through `setMatrix` to change the transform.
    pub fn getMatrix(self: *const Transform, frame: *Frame) !*DOMMatrix {
        return toDOMMatrix(self._item.matrix, frame);
    }

    pub fn setMatrix(self: *Transform, matrix_: ?Matrix.DOMMatrixInit, frame: *Frame) !void {
        try self.store(.{ .matrix = try affineFromInit(matrix_) }, frame);
    }

    pub fn setTranslate(self: *Transform, x: f64, y: f64, frame: *Frame) !void {
        try self.store(geometry.TransformItem.translate(x, y), frame);
    }

    pub fn setScale(self: *Transform, x: f64, y: f64, frame: *Frame) !void {
        try self.store(geometry.TransformItem.scale(x, y), frame);
    }

    pub fn setRotate(self: *Transform, angle: f64, cx: f64, cy: f64, frame: *Frame) !void {
        try self.store(geometry.TransformItem.rotate(angle, cx, cy), frame);
    }

    pub fn setSkewX(self: *Transform, angle: f64, frame: *Frame) !void {
        try self.store(geometry.TransformItem.skewX(angle), frame);
    }

    pub fn setSkewY(self: *Transform, angle: f64, frame: *Frame) !void {
        try self.store(geometry.TransformItem.skewY(angle), frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Transform);

        pub const Meta = struct {
            pub const name = "SVGTransform";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const @"type" = bridge.accessor(Transform.getType, null, .{});
        pub const angle = bridge.accessor(Transform.getAngle, null, .{});
        pub const matrix = bridge.accessor(Transform.getMatrix, null, .{});
        pub const setMatrix = bridge.function(Transform.setMatrix, .{ .dom_exception = true });
        pub const setTranslate = bridge.function(Transform.setTranslate, .{ .dom_exception = true });
        pub const setScale = bridge.function(Transform.setScale, .{ .dom_exception = true });
        pub const setRotate = bridge.function(Transform.setRotate, .{ .dom_exception = true });
        pub const setSkewX = bridge.function(Transform.setSkewX, .{ .dom_exception = true });
        pub const setSkewY = bridge.function(Transform.setSkewY, .{ .dom_exception = true });

        pub const SVG_TRANSFORM_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_TRANSFORM_MATRIX = bridge.property(1, .{ .template = true });
        pub const SVG_TRANSFORM_TRANSLATE = bridge.property(2, .{ .template = true });
        pub const SVG_TRANSFORM_SCALE = bridge.property(3, .{ .template = true });
        pub const SVG_TRANSFORM_ROTATE = bridge.property(4, .{ .template = true });
        pub const SVG_TRANSFORM_SKEWX = bridge.property(5, .{ .template = true });
        pub const SVG_TRANSFORM_SKEWY = bridge.property(6, .{ .template = true });
    };
};

pub const UnitTypes = struct {
    _unused: u8 = 0,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(UnitTypes);

        pub const Meta = struct {
            pub const name = "SVGUnitTypes";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const SVG_UNIT_TYPE_UNKNOWN = bridge.property(0, .{ .template = true });
        pub const SVG_UNIT_TYPE_USERSPACEONUSE = bridge.property(1, .{ .template = true });
        pub const SVG_UNIT_TYPE_OBJECTBOUNDINGBOX = bridge.property(2, .{ .template = true });
    };
};
