//! CSS Typed OM numeric values: units, math expressions and their arithmetic.
//! https://drafts.css-houdini.org/css-typed-om/#numeric-objects

const std = @import("std");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const values = @import("values.zig");
const StyleValue = values.StyleValue;

pub fn registerTypes() []const type {
    return &.{ CSSNumericValue, CSSUnitValue, CSSMathValue, CSSMathSum, CSSMathProduct, CSSMathNegate, CSSMathInvert, CSSMathMin, CSSMathMax, CSSMathClamp, CSSNumericArray, CSSNumericArray.Iterator };
}

const Dimension = enum { length, angle, time, frequency, resolution, flex, percent };
const dimension_count = @typeInfo(Dimension).@"enum".field_names.len;

/// Exponent of each base type; all zero for a number.
const Exponents = [dimension_count]i8;

const Unit = struct {
    name: []const u8,
    dimension: ?Dimension,
    /// Size in the dimension's canonical unit; 0 for context-relative units,
    /// which only convert to themselves.
    factor: f64 = 0,
};

fn relative(comptime names: []const []const u8) [names.len]Unit {
    var result: [names.len]Unit = undefined;
    for (names, &result) |name, *unit| unit.* = .{ .name = name, .dimension = .length };
    return result;
}

const units = [_]Unit{
    .{ .name = "number", .dimension = null, .factor = 1 },
    .{ .name = "percent", .dimension = .percent, .factor = 1 },
    .{ .name = "px", .dimension = .length, .factor = 1 },
    .{ .name = "cm", .dimension = .length, .factor = 96.0 / 2.54 },
    .{ .name = "mm", .dimension = .length, .factor = 96.0 / 25.4 },
    .{ .name = "Q", .dimension = .length, .factor = 96.0 / 101.6 },
    .{ .name = "in", .dimension = .length, .factor = 96 },
    .{ .name = "pt", .dimension = .length, .factor = 96.0 / 72.0 },
    .{ .name = "pc", .dimension = .length, .factor = 16 },
    .{ .name = "deg", .dimension = .angle, .factor = 1 },
    .{ .name = "grad", .dimension = .angle, .factor = 0.9 },
    .{ .name = "rad", .dimension = .angle, .factor = 180.0 / std.math.pi },
    .{ .name = "turn", .dimension = .angle, .factor = 360 },
    .{ .name = "s", .dimension = .time, .factor = 1 },
    .{ .name = "ms", .dimension = .time, .factor = 0.001 },
    .{ .name = "Hz", .dimension = .frequency, .factor = 1 },
    .{ .name = "kHz", .dimension = .frequency, .factor = 1000 },
    .{ .name = "dppx", .dimension = .resolution, .factor = 1 },
    .{ .name = "x", .dimension = .resolution, .factor = 1 },
    .{ .name = "dpi", .dimension = .resolution, .factor = 1.0 / 96.0 },
    .{ .name = "dpcm", .dimension = .resolution, .factor = 2.54 / 96.0 },
    .{ .name = "fr", .dimension = .flex, .factor = 1 },
} ++ relative(&.{ "em", "ex", "ch", "ic", "lh", "rem", "rex", "rch", "ric", "rlh", "cap", "rcap", "vw", "vh", "vi", "vb", "vmin", "vmax", "svw", "svh", "svi", "svb", "svmin", "svmax", "lvw", "lvh", "lvi", "lvb", "lvmin", "lvmax", "dvw", "dvh", "dvi", "dvb", "dvmin", "dvmax", "cqw", "cqh", "cqi", "cqb", "cqmin", "cqmax" });

fn findUnit(name: []const u8) ?*const Unit {
    if (std.mem.eql(u8, name, "%")) return &units[1];
    for (&units) |*unit| {
        if (std.ascii.eqlIgnoreCase(unit.name, name)) return unit;
    }
    return null;
}

/// `CSS.px(1)` and friends.
pub fn Factory(comptime name: []const u8) type {
    return struct {
        pub fn make(_: *const @import("../CSS.zig"), value: f64, frame: *Frame) !*CSSUnitValue {
            return newUnit(value, findUnit(name).?, frame);
        }
    };
}

pub const CSSNumericValue = struct {
    _proto: *StyleValue,
    _type: Type,

    pub const Type = union(enum) {
        unit: *CSSUnitValue,
        math: *CSSMathValue,
    };

    /// A CSSNumberish argument: a double or a CSSNumericValue.
    pub fn from(value: js.Value, frame: *Frame) !*CSSNumericValue {
        const local = frame.js.local orelse return error.NotHandled;
        if (value.isNumber()) {
            const unit = try newUnit(try local.jsValueToZig(f64, value), &units[0], frame);
            return unit._proto;
        }
        return local.jsValueToZig(*CSSNumericValue, value);
    }

    fn operands(self: ?*CSSNumericValue, args: []const js.Value, frame: *Frame) !std.ArrayList(*CSSNumericValue) {
        var list: std.ArrayList(*CSSNumericValue) = .empty;
        if (self) |first| try list.append(frame.arena, first);
        for (args) |arg| try list.append(frame.arena, try from(arg, frame));
        return list;
    }

    pub fn add(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !*CSSNumericValue {
        return sumOf((try operands(self, args, frame)).items, frame);
    }

    pub fn sub(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !*CSSNumericValue {
        var list = try operands(self, args, frame);
        for (list.items[1..]) |*item| item.* = try negate(item.*, frame);
        return sumOf(list.items, frame);
    }

    pub fn mul(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !*CSSNumericValue {
        return productOf((try operands(self, args, frame)).items, frame);
    }

    pub fn div(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !*CSSNumericValue {
        var list = try operands(self, args, frame);
        for (list.items[1..]) |*item| item.* = try invert(item.*, frame);
        return productOf(list.items, frame);
    }

    pub fn min(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !*CSSNumericValue {
        return extremum(.min, (try operands(self, args, frame)).items, frame);
    }

    pub fn max(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !*CSSNumericValue {
        return extremum(.max, (try operands(self, args, frame)).items, frame);
    }

    pub fn equals(self: *CSSNumericValue, args: []const js.Value, frame: *Frame) !bool {
        for (args) |arg| {
            if (!same(self, try from(arg, frame))) return false;
        }
        return true;
    }

    /// Convert to one unit. Fails for incompatible or non-linear values.
    pub fn to(self: *CSSNumericValue, name: []const u8, frame: *Frame) !*CSSUnitValue {
        const target = findUnit(name) orelse return error.SyntaxError;
        var terms: Terms = .empty;
        try collect(self, &terms, frame);
        var total: f64 = 0;
        for (terms.items) |term| total += try convert(term, target);
        return newUnit(total, target, frame);
    }

    pub fn toSum(self: *CSSNumericValue, names: []const []const u8, frame: *Frame) !*CSSMathSum {
        var terms: Terms = .empty;
        try collect(self, &terms, frame);

        var result: std.ArrayList(*CSSNumericValue) = .empty;
        if (names.len == 0) {
            for (terms.items) |term| try result.append(frame.arena, (try newUnit(term.value, term.unit, frame))._proto);
        } else {
            for (names) |name| {
                const target = findUnit(name) orelse return error.SyntaxError;
                var total: f64 = 0;
                var i: usize = 0;
                while (i < terms.items.len) {
                    total += convert(terms.items[i], target) catch {
                        i += 1;
                        continue;
                    };
                    _ = terms.orderedRemove(i);
                }
                try result.append(frame.arena, (try newUnit(total, target, frame))._proto);
            }
            if (terms.items.len > 0) return error.TypeError;
        }
        return newList(CSSMathSum, .sum, result.items, frame);
    }

    pub fn getType(self: *CSSNumericValue, frame: *Frame) !js.Object {
        const exponents = try typeOf(self);
        const local = frame.js.local orelse return error.NotHandled;
        const object = local.newObject();
        inline for (@typeInfo(Dimension).@"enum".field_names, 0..) |name, i| {
            if (exponents[i] != 0) _ = try object.set(name, @as(i32, exponents[i]), .{});
        }
        return object;
    }

    pub fn parse(text: []const u8, frame: *Frame) !*CSSNumericValue {
        return parseText(text, frame) catch |err| switch (err) {
            error.OutOfMemory => err,
            else => error.SyntaxError,
        };
    }

    /// Serialize; `nested` means already inside a math function.
    pub fn write(self: *const CSSNumericValue, writer: *std.Io.Writer, nested: bool) std.Io.Writer.Error!void {
        switch (self._type) {
            .unit => |u| try u.write(writer),
            .math => |m| switch (m._type) {
                .sum => |s| {
                    try writer.writeAll(if (nested) "(" else "calc(");
                    for (s._values._items, 0..) |item, i| {
                        if (i > 0) {
                            if (negated(item)) |inner| {
                                try writer.writeAll(" - ");
                                try inner.write(writer, true);
                                continue;
                            }
                            try writer.writeAll(" + ");
                        }
                        try item.write(writer, true);
                    }
                    try writer.writeByte(')');
                },
                .product => |p| {
                    try writer.writeAll(if (nested) "(" else "calc(");
                    for (p._values._items, 0..) |item, i| {
                        if (i > 0) {
                            if (inverted(item)) |inner| {
                                try writer.writeAll(" / ");
                                try inner.write(writer, true);
                                continue;
                            }
                            try writer.writeAll(" * ");
                        }
                        try item.write(writer, true);
                    }
                    try writer.writeByte(')');
                },
                .negate => |n| {
                    try writer.writeAll(if (nested) "(-" else "calc(-");
                    try n._value.write(writer, true);
                    try writer.writeByte(')');
                },
                .invert => |n| {
                    try writer.writeAll(if (nested) "(1 / " else "calc(1 / ");
                    try n._value.write(writer, true);
                    try writer.writeByte(')');
                },
                .min, .max => {
                    const list = if (m._type == .min) m._type.min._values else m._type.max._values;
                    try writer.writeAll(if (m._type == .min) "min(" else "max(");
                    for (list._items, 0..) |item, i| {
                        if (i > 0) try writer.writeAll(", ");
                        try item.write(writer, true);
                    }
                    try writer.writeByte(')');
                },
                .clamp => |c| {
                    try writer.writeAll("clamp(");
                    try c._lower.write(writer, true);
                    try writer.writeAll(", ");
                    try c._value.write(writer, true);
                    try writer.writeAll(", ");
                    try c._upper.write(writer, true);
                    try writer.writeByte(')');
                },
            },
        }
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSNumericValue);
        pub const Meta = struct {
            pub const name = "CSSNumericValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const add = bridge.function(CSSNumericValue.add, .{ .dom_exception = true });
        pub const sub = bridge.function(CSSNumericValue.sub, .{ .dom_exception = true });
        pub const mul = bridge.function(CSSNumericValue.mul, .{ .dom_exception = true });
        pub const div = bridge.function(CSSNumericValue.div, .{ .dom_exception = true });
        pub const min = bridge.function(CSSNumericValue.min, .{ .dom_exception = true });
        pub const max = bridge.function(CSSNumericValue.max, .{ .dom_exception = true });
        pub const equals = bridge.function(CSSNumericValue.equals, .{});
        pub const to = bridge.function(CSSNumericValue.to, .{ .dom_exception = true });
        pub const toSum = bridge.function(CSSNumericValue.toSum, .{ .dom_exception = true });
        pub const @"type" = bridge.function(CSSNumericValue.getType, .{ .dom_exception = true });
        pub const parse = bridge.function(CSSNumericValue.parse, .{ .static = true, .dom_exception = true });
    };
};

pub const CSSUnitValue = struct {
    _proto: *CSSNumericValue,
    _value: f64,
    _unit: *const Unit,

    pub fn init(value: f64, name: []const u8, frame: *Frame) !*CSSUnitValue {
        return newUnit(value, findUnit(name) orelse return error.TypeError, frame);
    }

    pub fn getValue(self: *const CSSUnitValue) f64 {
        return self._value;
    }
    pub fn setValue(self: *CSSUnitValue, value: f64) void {
        self._value = value;
    }
    pub fn getUnit(self: *const CSSUnitValue) []const u8 {
        return self._unit.name;
    }

    pub fn write(self: *const CSSUnitValue, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        const suffix = if (self._unit.dimension == null) "" else if (self._unit.dimension.? == .percent) "%" else self._unit.name;
        try writer.print("{d}{s}", .{ self._value, suffix });
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSUnitValue);
        pub const Meta = struct {
            pub const name = "CSSUnitValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSUnitValue.init, .{});
        pub const value = bridge.accessor(CSSUnitValue.getValue, CSSUnitValue.setValue, .{});
        pub const unit = bridge.accessor(CSSUnitValue.getUnit, null, .{});
    };
};

/// Kept separate from `CSSMathValue.Type` so the generic math classes do not
/// depend on the union that points back at them.
const Operator = enum { sum, product, negate, invert, min, max, clamp };

pub const CSSMathValue = struct {
    _proto: *CSSNumericValue,
    _type: Type,

    pub const Type = union(Operator) {
        sum: *CSSMathSum,
        product: *CSSMathProduct,
        negate: *CSSMathNegate,
        invert: *CSSMathInvert,
        min: *CSSMathMin,
        max: *CSSMathMax,
        clamp: *CSSMathClamp,
    };

    pub fn getOperator(self: *const CSSMathValue) []const u8 {
        return @tagName(self._type);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSMathValue);
        pub const Meta = struct {
            pub const name = "CSSMathValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const operator = bridge.accessor(CSSMathValue.getOperator, null, .{});
    };
};

fn ListMath(comptime interface: []const u8, comptime tag: Operator) type {
    return struct {
        const Self = @This();
        _proto: *CSSMathValue,
        _values: *CSSNumericArray,

        pub fn init(args: []const js.Value, frame: *Frame) !*Self {
            const list = try CSSNumericValue.operands(null, args, frame);
            if (list.items.len == 0) return error.SyntaxError;
            if (tag == .product) _ = try productType(list.items) else _ = try commonType(list.items);
            return newList(Self, tag, list.items, frame);
        }

        pub fn getValues(self: *const Self) *CSSNumericArray {
            return self._values;
        }

        pub const JsApi = struct {
            pub const bridge = js.Bridge(Self);
            pub const Meta = struct {
                pub const name = interface;
                pub const prototype_chain = bridge.prototypeChain();
                pub var class_id: bridge.ClassId = undefined;
            };
            pub const constructor = bridge.constructor(Self.init, .{ .dom_exception = true });
            pub const values = bridge.accessor(Self.getValues, null, .{});
        };
    };
}

fn UnaryMath(comptime interface: []const u8, comptime tag: Operator) type {
    return struct {
        const Self = @This();
        _proto: *CSSMathValue,
        _value: *CSSNumericValue,

        pub fn init(value: js.Value, frame: *Frame) !*Self {
            return newUnary(Self, tag, try CSSNumericValue.from(value, frame), frame);
        }

        pub fn getValue(self: *const Self) *CSSNumericValue {
            return self._value;
        }

        pub const JsApi = struct {
            pub const bridge = js.Bridge(Self);
            pub const Meta = struct {
                pub const name = interface;
                pub const prototype_chain = bridge.prototypeChain();
                pub var class_id: bridge.ClassId = undefined;
            };
            pub const constructor = bridge.constructor(Self.init, .{ .dom_exception = true });
            pub const value = bridge.accessor(Self.getValue, null, .{});
        };
    };
}

pub const CSSMathSum = ListMath("CSSMathSum", .sum);
pub const CSSMathProduct = ListMath("CSSMathProduct", .product);
pub const CSSMathMin = ListMath("CSSMathMin", .min);
pub const CSSMathMax = ListMath("CSSMathMax", .max);
pub const CSSMathNegate = UnaryMath("CSSMathNegate", .negate);
pub const CSSMathInvert = UnaryMath("CSSMathInvert", .invert);

pub const CSSMathClamp = struct {
    _proto: *CSSMathValue,
    _lower: *CSSNumericValue,
    _value: *CSSNumericValue,
    _upper: *CSSNumericValue,

    pub fn init(lower: js.Value, value: js.Value, upper: js.Value, frame: *Frame) !*CSSMathClamp {
        return create(
            try CSSNumericValue.from(lower, frame),
            try CSSNumericValue.from(value, frame),
            try CSSNumericValue.from(upper, frame),
            frame,
        );
    }

    fn create(lower: *CSSNumericValue, value: *CSSNumericValue, upper: *CSSNumericValue, frame: *Frame) !*CSSMathClamp {
        _ = try commonType(&.{ lower, value, upper });
        const self = try frame._factory.create(CSSMathClamp{ ._proto = undefined, ._lower = lower, ._value = value, ._upper = upper });
        self._proto = try newMath(.{ .clamp = self }, frame);
        return self;
    }

    pub fn getLower(self: *const CSSMathClamp) *CSSNumericValue {
        return self._lower;
    }
    pub fn getValue(self: *const CSSMathClamp) *CSSNumericValue {
        return self._value;
    }
    pub fn getUpper(self: *const CSSMathClamp) *CSSNumericValue {
        return self._upper;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSMathClamp);
        pub const Meta = struct {
            pub const name = "CSSMathClamp";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSMathClamp.init, .{ .dom_exception = true });
        pub const lower = bridge.accessor(CSSMathClamp.getLower, null, .{});
        pub const value = bridge.accessor(CSSMathClamp.getValue, null, .{});
        pub const upper = bridge.accessor(CSSMathClamp.getUpper, null, .{});
    };
};

pub const CSSNumericArray = struct {
    _items: []const *CSSNumericValue,

    pub fn getLength(self: *const CSSNumericArray) u32 {
        return @intCast(self._items.len);
    }

    fn indexedGet(self: *CSSNumericArray, index: usize, _: *Frame) !*CSSNumericValue {
        if (index >= self._items.len) return error.NotHandled;
        return self._items[index];
    }

    fn getIndexes(self: *CSSNumericArray, frame: *Frame) !js.Array {
        var array = frame.js.local.?.newArray(self.getLength());
        for (0..self._items.len) |i| {
            _ = try array.set(@intCast(i), i, .{});
        }
        return array;
    }

    pub fn iterator(self: *CSSNumericArray, exec: *const js.Execution) !*Iterator {
        return Iterator.init(.{ .list = self }, exec);
    }

    pub const Iterator = @import("../../collections/iterator.zig").Entry(struct {
        list: *CSSNumericArray,
        index: u32 = 0,

        pub fn next(self: *@This(), _: *const js.Execution) ?*CSSNumericValue {
            if (self.index >= self.list._items.len) return null;
            defer self.index += 1;
            return self.list._items[self.index];
        }
    }, null);

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSNumericArray);
        pub const Meta = struct {
            pub const name = "CSSNumericArray";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const length = bridge.accessor(CSSNumericArray.getLength, null, .{});
        pub const @"[]" = bridge.indexed(CSSNumericArray.indexedGet, CSSNumericArray.getIndexes, .{ .null_as_undefined = true });
        pub const symbol_iterator = bridge.iterator(CSSNumericArray.iterator, .{});
    };
};

// ---- construction -------------------------------------------------------

fn newNumeric(typ: CSSNumericValue.Type, frame: *Frame) !*CSSNumericValue {
    const numeric = try frame._factory.create(CSSNumericValue{ ._proto = undefined, ._type = typ });
    numeric._proto = try values.newStyle(.{ .numeric = numeric }, "", frame);
    return numeric;
}

fn newUnit(value: f64, unit: *const Unit, frame: *Frame) !*CSSUnitValue {
    const self = try frame._factory.create(CSSUnitValue{ ._proto = undefined, ._value = value, ._unit = unit });
    self._proto = try newNumeric(.{ .unit = self }, frame);
    return self;
}

fn newMath(typ: CSSMathValue.Type, frame: *Frame) !*CSSMathValue {
    const math = try frame._factory.create(CSSMathValue{ ._proto = undefined, ._type = typ });
    math._proto = try newNumeric(.{ .math = math }, frame);
    return math;
}

fn newList(comptime T: type, comptime tag: Operator, items: []const *CSSNumericValue, frame: *Frame) !*T {
    const array = try frame._factory.create(CSSNumericArray{ ._items = try frame.arena.dupe(*CSSNumericValue, items) });
    const self = try frame._factory.create(T{ ._proto = undefined, ._values = array });
    self._proto = try newMath(@unionInit(CSSMathValue.Type, @tagName(tag), self), frame);
    return self;
}

fn newUnary(comptime T: type, comptime tag: Operator, value: *CSSNumericValue, frame: *Frame) !*T {
    const self = try frame._factory.create(T{ ._proto = undefined, ._value = value });
    self._proto = try newMath(@unionInit(CSSMathValue.Type, @tagName(tag), self), frame);
    return self;
}

// ---- arithmetic ---------------------------------------------------------

fn negated(value: *const CSSNumericValue) ?*CSSNumericValue {
    if (value._type == .math and value._type.math._type == .negate) return value._type.math._type.negate._value;
    return null;
}

fn inverted(value: *const CSSNumericValue) ?*CSSNumericValue {
    if (value._type == .math and value._type.math._type == .invert) return value._type.math._type.invert._value;
    return null;
}

fn negate(value: *CSSNumericValue, frame: *Frame) !*CSSNumericValue {
    if (negated(value)) |inner| return inner;
    if (value._type == .unit) {
        const unit = value._type.unit;
        return (try newUnit(-unit._value, unit._unit, frame))._proto;
    }
    return (try newUnary(CSSMathNegate, .negate, value, frame))._proto._proto;
}

fn invert(value: *CSSNumericValue, frame: *Frame) !*CSSNumericValue {
    if (inverted(value)) |inner| return inner;
    if (value._type == .unit and value._type.unit._unit.dimension == null) {
        const number = value._type.unit._value;
        if (number == 0) return error.RangeError;
        return (try newUnit(1 / number, &units[0], frame))._proto;
    }
    return (try newUnary(CSSMathInvert, .invert, value, frame))._proto._proto;
}

/// The unit shared by every operand, if they are all plain unit values.
fn sharedUnit(items: []const *CSSNumericValue) ?*const Unit {
    for (items) |item| {
        if (item._type != .unit or item._type.unit._unit != items[0]._type.unit._unit) return null;
    }
    return items[0]._type.unit._unit;
}

fn sumOf(items: []const *CSSNumericValue, frame: *Frame) !*CSSNumericValue {
    var flat: std.ArrayList(*CSSNumericValue) = .empty;
    for (items) |item| {
        if (item._type == .math and item._type.math._type == .sum) {
            try flat.appendSlice(frame.arena, item._type.math._type.sum._values._items);
        } else try flat.append(frame.arena, item);
    }
    if (sharedUnit(flat.items)) |unit| {
        var total: f64 = 0;
        for (flat.items) |item| total += item._type.unit._value;
        return (try newUnit(total, unit, frame))._proto;
    }
    _ = try commonType(flat.items);
    return (try newList(CSSMathSum, .sum, flat.items, frame))._proto._proto;
}

fn productOf(items: []const *CSSNumericValue, frame: *Frame) !*CSSNumericValue {
    var flat: std.ArrayList(*CSSNumericValue) = .empty;
    for (items) |item| {
        if (item._type == .math and item._type.math._type == .product) {
            try flat.appendSlice(frame.arena, item._type.math._type.product._values._items);
        } else try flat.append(frame.arena, item);
    }

    // Scaling one dimension by numbers stays a unit value.
    var total: f64 = 1;
    var unit: *const Unit = &units[0];
    for (flat.items) |item| {
        if (item._type != .unit) break;
        const operand = item._type.unit;
        if (operand._unit.dimension != null) {
            if (unit.dimension != null) break;
            unit = operand._unit;
        }
        total *= operand._value;
    } else return (try newUnit(total, unit, frame))._proto;

    _ = try productType(flat.items);
    return (try newList(CSSMathProduct, .product, flat.items, frame))._proto._proto;
}

fn extremum(comptime tag: Operator, items: []const *CSSNumericValue, frame: *Frame) !*CSSNumericValue {
    if (sharedUnit(items)) |unit| {
        var best = items[0]._type.unit._value;
        for (items[1..]) |item| {
            const value = item._type.unit._value;
            best = if (tag == .min) @min(best, value) else @max(best, value);
        }
        return (try newUnit(best, unit, frame))._proto;
    }
    _ = try commonType(items);
    const T = if (tag == .min) CSSMathMin else CSSMathMax;
    return (try newList(T, tag, items, frame))._proto._proto;
}

fn same(a: *const CSSNumericValue, b: *const CSSNumericValue) bool {
    if (a._type == .unit) {
        return b._type == .unit and a._type.unit._unit == b._type.unit._unit and a._type.unit._value == b._type.unit._value;
    }
    if (b._type != .math) return false;
    const x = a._type.math._type;
    const y = b._type.math._type;
    if (std.meta.activeTag(x) != std.meta.activeTag(y)) return false;
    return switch (x) {
        .sum => |v| sameList(v._values, y.sum._values),
        .product => |v| sameList(v._values, y.product._values),
        .min => |v| sameList(v._values, y.min._values),
        .max => |v| sameList(v._values, y.max._values),
        .negate => |v| same(v._value, y.negate._value),
        .invert => |v| same(v._value, y.invert._value),
        .clamp => |v| same(v._lower, y.clamp._lower) and same(v._value, y.clamp._value) and same(v._upper, y.clamp._upper),
    };
}

fn sameList(a: *const CSSNumericArray, b: *const CSSNumericArray) bool {
    if (a._items.len != b._items.len) return false;
    for (a._items, b._items) |x, y| {
        if (!same(x, y)) return false;
    }
    return true;
}

fn typeOf(value: *const CSSNumericValue) error{TypeError}!Exponents {
    var result: Exponents = @splat(0);
    switch (value._type) {
        .unit => |u| if (u._unit.dimension) |dimension| {
            result[@backingInt(dimension)] = 1;
        },
        .math => |m| switch (m._type) {
            .sum => |v| return commonType(v._values._items),
            .min => |v| return commonType(v._values._items),
            .max => |v| return commonType(v._values._items),
            .clamp => |v| return commonType(&.{ v._lower, v._value, v._upper }),
            .product => |v| return productType(v._values._items),
            .negate => |v| return typeOf(v._value),
            .invert => |v| {
                result = try typeOf(v._value);
                for (&result) |*exponent| exponent.* = -exponent.*;
            },
        },
    }
    return result;
}

/// The type of an addition. A percentage resolves against the other operand.
fn commonType(items: []const *const CSSNumericValue) error{TypeError}!Exponents {
    var percent: Exponents = @splat(0);
    percent[@backingInt(Dimension.percent)] = 1;
    const number: Exponents = @splat(0);

    var result: ?Exponents = null;
    for (items) |item| {
        const next = try typeOf(item);
        const current = result orelse {
            result = next;
            continue;
        };
        if (std.meta.eql(current, next)) continue;
        if (std.meta.eql(next, percent) and !std.meta.eql(current, number)) continue;
        if (std.meta.eql(current, percent) and !std.meta.eql(next, number)) {
            result = next;
            continue;
        }
        return error.TypeError;
    }
    return result orelse number;
}

fn productType(items: []const *const CSSNumericValue) error{TypeError}!Exponents {
    var result: Exponents = @splat(0);
    for (items) |item| {
        const next = try typeOf(item);
        for (&result, next) |*total, exponent| total.* +|= exponent;
    }
    return result;
}

const Term = struct { value: f64, unit: *const Unit };
const Terms = std.ArrayList(Term);

fn addTerm(terms: *Terms, term: Term, frame: *Frame) !void {
    for (terms.items) |*existing| {
        if (existing.unit == term.unit) {
            existing.value += term.value;
            return;
        }
    }
    try terms.append(frame.arena, term);
}

/// Reduce to a sum of unit values, or TypeError when the value is not linear.
fn collect(value: *const CSSNumericValue, terms: *Terms, frame: *Frame) !void {
    switch (value._type) {
        .unit => |u| try addTerm(terms, .{ .value = u._value, .unit = u._unit }, frame),
        .math => |m| switch (m._type) {
            .sum => |v| for (v._values._items) |item| try collect(item, terms, frame),
            .negate => |v| {
                var inner: Terms = .empty;
                try collect(v._value, &inner, frame);
                for (inner.items) |term| try addTerm(terms, .{ .value = -term.value, .unit = term.unit }, frame);
            },
            .product => |v| {
                var scale: f64 = 1;
                var dimensional: Terms = .empty;
                for (v._values._items) |item| {
                    const divisor = inverted(item);
                    var inner: Terms = .empty;
                    try collect(divisor orelse item, &inner, frame);
                    if (inner.items.len == 1 and inner.items[0].unit.dimension == null) {
                        const number = inner.items[0].value;
                        scale *= if (divisor != null) 1 / number else number;
                    } else {
                        if (divisor != null or dimensional.items.len > 0) return error.TypeError;
                        dimensional = inner;
                    }
                }
                if (dimensional.items.len == 0) return addTerm(terms, .{ .value = scale, .unit = &units[0] }, frame);
                for (dimensional.items) |term| try addTerm(terms, .{ .value = term.value * scale, .unit = term.unit }, frame);
            },
            .invert, .min, .max, .clamp => return error.TypeError,
        },
    }
}

fn convert(term: Term, target: *const Unit) !f64 {
    if (term.unit == target) return term.value;
    if (term.unit.dimension != target.dimension or term.unit.factor == 0 or target.factor == 0) return error.TypeError;
    return term.value * term.unit.factor / target.factor;
}

// ---- parsing ------------------------------------------------------------

/// One `<number>`, dimension or math function, and nothing else.
pub fn parseText(text: []const u8, frame: *Frame) !*CSSNumericValue {
    var parser = Parser{ .text = text, .frame = frame };
    const result = try parser.operand(0);
    parser.skipSpace();
    if (parser.index != text.len) return error.SyntaxError;
    return result;
}

const Parser = struct {
    text: []const u8,
    index: usize = 0,
    frame: *Frame,

    const max_depth = 32;
    const Error = error{ SyntaxError, TypeError, RangeError, OutOfMemory };

    fn skipSpace(self: *Parser) void {
        while (self.index < self.text.len and std.ascii.isWhitespace(self.text[self.index])) self.index += 1;
    }

    fn eat(self: *Parser, c: u8) bool {
        self.skipSpace();
        if (self.index >= self.text.len or self.text[self.index] != c) return false;
        self.index += 1;
        return true;
    }

    fn sum(self: *Parser, depth: u8) anyerror!*CSSNumericValue {
        var items: std.ArrayList(*CSSNumericValue) = .empty;
        try items.append(self.frame.arena, try self.product(depth));
        while (true) {
            if (self.eat('+')) {
                try items.append(self.frame.arena, try self.product(depth));
            } else if (self.eat('-')) {
                const value = try self.product(depth);
                const wrapped = try newUnary(CSSMathNegate, .negate, value, self.frame);
                try items.append(self.frame.arena, wrapped._proto._proto);
            } else break;
        }
        if (items.items.len == 1) return items.items[0];
        _ = try commonType(items.items);
        return (try newList(CSSMathSum, .sum, items.items, self.frame))._proto._proto;
    }

    fn product(self: *Parser, depth: u8) anyerror!*CSSNumericValue {
        var items: std.ArrayList(*CSSNumericValue) = .empty;
        try items.append(self.frame.arena, try self.operand(depth));
        while (true) {
            if (self.eat('*')) {
                try items.append(self.frame.arena, try self.operand(depth));
            } else if (self.eat('/')) {
                const value = try self.operand(depth);
                const wrapped = try newUnary(CSSMathInvert, .invert, value, self.frame);
                try items.append(self.frame.arena, wrapped._proto._proto);
            } else break;
        }
        if (items.items.len == 1) return items.items[0];
        _ = try productType(items.items);
        return (try newList(CSSMathProduct, .product, items.items, self.frame))._proto._proto;
    }

    fn operand(self: *Parser, depth: u8) anyerror!*CSSNumericValue {
        if (depth >= max_depth) return error.SyntaxError;
        if (self.eat('(')) {
            const value = try self.sum(depth + 1);
            if (!self.eat(')')) return error.SyntaxError;
            return value;
        }

        const start = self.index;
        while (self.index < self.text.len and std.ascii.isAlphabetic(self.text[self.index])) self.index += 1;
        const word = self.text[start..self.index];
        if (word.len > 0) return self.function(word, depth);

        return self.dimension();
    }

    fn function(self: *Parser, word: []const u8, depth: u8) anyerror!*CSSNumericValue {
        if (self.index >= self.text.len or self.text[self.index] != '(') return error.SyntaxError;
        self.index += 1;

        var args: std.ArrayList(*CSSNumericValue) = .empty;
        while (true) {
            try args.append(self.frame.arena, try self.sum(depth + 1));
            if (!self.eat(',')) break;
        }
        if (!self.eat(')')) return error.SyntaxError;

        const list = args.items;
        if (std.ascii.eqlIgnoreCase(word, "calc") and list.len == 1) {
            // calc() always yields a math value.
            if (list[0]._type == .math) return list[0];
            return (try newList(CSSMathSum, .sum, list, self.frame))._proto._proto;
        }
        _ = try commonType(list);
        if (std.ascii.eqlIgnoreCase(word, "min")) return (try newList(CSSMathMin, .min, list, self.frame))._proto._proto;
        if (std.ascii.eqlIgnoreCase(word, "max")) return (try newList(CSSMathMax, .max, list, self.frame))._proto._proto;
        if (std.ascii.eqlIgnoreCase(word, "clamp") and list.len == 3) {
            return (try CSSMathClamp.create(list[0], list[1], list[2], self.frame))._proto._proto;
        }
        return error.SyntaxError;
    }

    fn dimension(self: *Parser) anyerror!*CSSNumericValue {
        const start = self.index;
        const text = self.text;
        var end = start;
        if (end < text.len and (text[end] == '+' or text[end] == '-')) end += 1;
        var digits = false;
        while (end < text.len and (std.ascii.isDigit(text[end]) or text[end] == '.')) : (end += 1) digits = true;
        if (!digits) return error.SyntaxError;
        // An exponent, unless the `e` starts a unit such as `em`.
        if (end + 1 < text.len and (text[end] == 'e' or text[end] == 'E')) {
            var exponent = end + 1;
            if (text[exponent] == '+' or text[exponent] == '-') exponent += 1;
            if (exponent < text.len and std.ascii.isDigit(text[exponent])) {
                end = exponent;
                while (end < text.len and std.ascii.isDigit(text[end])) end += 1;
            }
        }
        const number = std.fmt.parseFloat(f64, text[start..end]) catch return error.SyntaxError;

        var unit_end = end;
        while (unit_end < text.len and (std.ascii.isAlphabetic(text[unit_end]) or text[unit_end] == '%')) unit_end += 1;
        const unit = if (unit_end == end) &units[0] else findUnit(text[end..unit_end]) orelse return error.SyntaxError;
        self.index = unit_end;
        return (try newUnit(number, unit, self.frame))._proto;
    }
};
