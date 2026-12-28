//! CSS Typed OM transform values.
//! https://drafts.css-houdini.org/css-typed-om/#transformvalue-objects

const std = @import("std");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const DOMMatrix = @import("../../dom/DOMMatrix.zig");
const DOMMatrixReadOnly = @import("../../dom/DOMMatrixReadOnly.zig");
const numeric = @import("numeric.zig");
const values = @import("values.zig");

const Numeric = numeric.CSSNumericValue;

pub fn registerTypes() []const type {
    return &.{ CSSTransformValue, CSSTransformValue.Iterator, CSSTransformComponent, CSSTranslate, CSSRotate, CSSScale, CSSSkew, CSSSkewX, CSSSkewY, CSSPerspective, CSSMatrixComponent };
}

fn matrixFromText(text: []const u8, exec: *const js.Execution) !*DOMMatrix {
    const local = exec.context.local orelse return error.NotHandled;
    return DOMMatrix.init(local.newString(text).toValue(), exec);
}

pub const CSSTransformValue = struct {
    _proto: *values.StyleValue,
    _components: []const *CSSTransformComponent,

    pub fn init(components: []const *CSSTransformComponent, frame: *Frame) !*CSSTransformValue {
        if (components.len == 0) return error.TypeError;
        const self = try frame._factory.create(CSSTransformValue{
            ._proto = undefined,
            ._components = try frame.arena.dupe(*CSSTransformComponent, components),
        });
        self._proto = try values.newStyle(.{ .transform = self }, "", frame);
        return self;
    }

    /// Parse a transform list such as `translate(1px, 2px) rotate(45deg)`.
    pub fn parse(text: []const u8, frame: *Frame) !*CSSTransformValue {
        var list: std.ArrayList(*CSSTransformComponent) = .empty;
        var rest = std.mem.trim(u8, text, &std.ascii.whitespace);
        while (rest.len > 0) {
            const open = std.mem.indexOfScalar(u8, rest, '(') orelse return error.SyntaxError;
            var depth: usize = 0;
            var close = open;
            while (close < rest.len) : (close += 1) {
                if (rest[close] == '(') depth += 1;
                if (rest[close] == ')') {
                    depth -= 1;
                    if (depth == 0) break;
                }
            }
            if (close == rest.len) return error.SyntaxError;
            try list.append(frame.arena, try parseComponent(rest[0..open], rest[open + 1 .. close], frame));
            rest = std.mem.trimStart(u8, rest[close + 1 ..], &std.ascii.whitespace);
        }
        return init(list.items, frame);
    }

    fn parseComponent(name: []const u8, arguments: []const u8, frame: *Frame) !*CSSTransformComponent {
        const parts = try values.splitList(arguments, frame);
        var args: [16]*Numeric = undefined;
        if (parts.len > args.len) return error.SyntaxError;
        for (parts, args[0..parts.len]) |part, *arg| arg.* = try numeric.parseText(part, frame);
        const n = parts.len;

        const eql = std.ascii.eqlIgnoreCase;
        if (eql(name, "translate") and (n == 1 or n == 2)) {
            return (try CSSTranslate.create(args[0], if (n == 2) args[1] else try zero("px", frame), null, frame))._proto;
        }
        if (eql(name, "translate3d") and n == 3) return (try CSSTranslate.create(args[0], args[1], args[2], frame))._proto;
        if (eql(name, "translatex") and n == 1) return (try CSSTranslate.create(args[0], try zero("px", frame), null, frame))._proto;
        if (eql(name, "translatey") and n == 1) return (try CSSTranslate.create(try zero("px", frame), args[0], null, frame))._proto;
        if (eql(name, "rotate") and n == 1) return (try CSSRotate.create(null, args[0], frame))._proto;
        if (eql(name, "rotate3d") and n == 4) return (try CSSRotate.create(.{ args[0], args[1], args[2] }, args[3], frame))._proto;
        if (eql(name, "scale") and (n == 1 or n == 2)) return (try CSSScale.create(args[0], args[n - 1], null, frame))._proto;
        if (eql(name, "scale3d") and n == 3) return (try CSSScale.create(args[0], args[1], args[2], frame))._proto;
        if (eql(name, "skew") and (n == 1 or n == 2)) {
            return (try CSSSkew.create(args[0], if (n == 2) args[1] else try zero("deg", frame), frame))._proto;
        }
        if (eql(name, "skewx") and n == 1) return (try CSSSkewX.create(args[0], frame))._proto;
        if (eql(name, "skewy") and n == 1) return (try CSSSkewY.create(args[0], frame))._proto;
        if (eql(name, "perspective") and n == 1) return (try CSSPerspective.create(args[0], frame))._proto;
        if (eql(name, "matrix") or eql(name, "matrix3d")) {
            const text = try std.fmt.allocPrint(frame.call_arena, "{s}({s})", .{ name, arguments });
            const temporary = try matrixFromText(text, &frame.js.execution);
            // Never handed to JS, so this is its only owner.
            defer temporary._proto.deinit(frame._page);
            const is_2d = temporary._proto._is_2d;
            return (try CSSMatrixComponent.create(temporary._proto, is_2d, frame))._proto;
        }
        return error.SyntaxError;
    }

    pub fn write(self: *const CSSTransformValue, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        for (self._components, 0..) |component, i| {
            if (i > 0) try writer.writeByte(' ');
            try component.write(writer);
        }
    }

    pub fn getLength(self: *const CSSTransformValue) u32 {
        return @intCast(self._components.len);
    }

    pub fn getIs2D(self: *const CSSTransformValue) bool {
        for (self._components) |component| {
            if (!component._is_2d) return false;
        }
        return true;
    }

    pub fn toMatrix(self: *const CSSTransformValue, exec: *const js.Execution) !*DOMMatrix {
        var out = std.Io.Writer.Allocating.init(exec.call_arena);
        try self.write(&out.writer);
        return matrixFromText(out.written(), exec);
    }

    fn indexedGet(self: *CSSTransformValue, index: usize, _: *Frame) !*CSSTransformComponent {
        if (index >= self._components.len) return error.NotHandled;
        return self._components[index];
    }

    fn getIndexes(self: *CSSTransformValue, frame: *Frame) !js.Array {
        var array = frame.js.local.?.newArray(self.getLength());
        for (0..self._components.len) |i| {
            _ = try array.set(@intCast(i), i, .{});
        }
        return array;
    }

    pub fn iterator(self: *CSSTransformValue, exec: *const js.Execution) !*Iterator {
        return Iterator.init(.{ .list = self }, exec);
    }

    pub const Iterator = @import("../../collections/iterator.zig").Entry(struct {
        list: *CSSTransformValue,
        index: u32 = 0,

        pub fn next(self: *@This(), _: *const js.Execution) ?*CSSTransformComponent {
            if (self.index >= self.list._components.len) return null;
            defer self.index += 1;
            return self.list._components[self.index];
        }
    }, null);

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSTransformValue);
        pub const Meta = struct {
            pub const name = "CSSTransformValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSTransformValue.init, .{ .dom_exception = true });
        pub const length = bridge.accessor(CSSTransformValue.getLength, null, .{});
        pub const is2D = bridge.accessor(CSSTransformValue.getIs2D, null, .{});
        pub const toMatrix = bridge.function(CSSTransformValue.toMatrix, .{ .dom_exception = true });
        pub const @"[]" = bridge.indexed(CSSTransformValue.indexedGet, CSSTransformValue.getIndexes, .{ .null_as_undefined = true });
        pub const symbol_iterator = bridge.iterator(CSSTransformValue.iterator, .{});
    };
};

pub const CSSTransformComponent = struct {
    _type: Type,
    _is_2d: bool,

    pub const Type = union(enum) {
        translate: *CSSTranslate,
        rotate: *CSSRotate,
        scale: *CSSScale,
        skew: *CSSSkew,
        skew_x: *CSSSkewX,
        skew_y: *CSSSkewY,
        perspective: *CSSPerspective,
        matrix: *CSSMatrixComponent,
    };

    fn writeCall(writer: *std.Io.Writer, name: []const u8, args: []const *const Numeric) std.Io.Writer.Error!void {
        try writer.print("{s}(", .{name});
        for (args, 0..) |arg, i| {
            if (i > 0) try writer.writeAll(", ");
            try arg.write(writer, false);
        }
        try writer.writeByte(')');
    }

    pub fn write(self: *const CSSTransformComponent, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        const is_2d = self._is_2d;
        switch (self._type) {
            .translate => |t| if (is_2d)
                try writeCall(writer, "translate", &.{ t._x, t._y })
            else
                try writeCall(writer, "translate3d", &.{ t._x, t._y, t._z }),
            .rotate => |r| if (is_2d)
                try writeCall(writer, "rotate", &.{r._angle})
            else
                try writeCall(writer, "rotate3d", &.{ r._x, r._y, r._z, r._angle }),
            .scale => |s| if (is_2d)
                try writeCall(writer, "scale", &.{ s._x, s._y })
            else
                try writeCall(writer, "scale3d", &.{ s._x, s._y, s._z }),
            .skew => |s| try writeCall(writer, "skew", &.{ s._ax, s._ay }),
            .skew_x => |s| try writeCall(writer, "skewX", &.{s._ax}),
            .skew_y => |s| try writeCall(writer, "skewY", &.{s._ay}),
            .perspective => |p| try writeCall(writer, "perspective", &.{p._length}),
            .matrix => |m| {
                const v = m._matrix._m;
                if (is_2d) {
                    try writer.print("matrix({d}, {d}, {d}, {d}, {d}, {d})", .{ v[0], v[1], v[4], v[5], v[12], v[13] });
                } else {
                    try writer.writeAll("matrix3d(");
                    for (v, 0..) |item, i| {
                        if (i > 0) try writer.writeAll(", ");
                        try writer.print("{d}", .{item});
                    }
                    try writer.writeByte(')');
                }
            },
        }
    }

    pub fn toString(self: *const CSSTransformComponent, frame: *Frame) ![]const u8 {
        var out = std.Io.Writer.Allocating.init(frame.call_arena);
        try self.write(&out.writer);
        return out.written();
    }

    pub fn toMatrix(self: *const CSSTransformComponent, exec: *const js.Execution) !*DOMMatrix {
        var out = std.Io.Writer.Allocating.init(exec.call_arena);
        try self.write(&out.writer);
        return matrixFromText(out.written(), exec);
    }

    pub fn getIs2D(self: *const CSSTransformComponent) bool {
        return self._is_2d;
    }
    pub fn setIs2D(self: *CSSTransformComponent, is_2d: bool) void {
        // skew and translate-less forms are inherently two-dimensional.
        switch (self._type) {
            .skew, .skew_x, .skew_y => {},
            .perspective => {},
            else => self._is_2d = is_2d,
        }
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSTransformComponent);
        pub const Meta = struct {
            pub const name = "CSSTransformComponent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const is2D = bridge.accessor(CSSTransformComponent.getIs2D, CSSTransformComponent.setIs2D, .{});
        pub const toMatrix = bridge.function(CSSTransformComponent.toMatrix, .{ .dom_exception = true });
        pub const toString = bridge.function(CSSTransformComponent.toString, .{});
    };
};

fn zero(unit: []const u8, frame: *Frame) !*Numeric {
    return (try numeric.CSSUnitValue.init(0, unit, frame))._proto;
}

fn attach(self: anytype, typ: CSSTransformComponent.Type, is_2d: bool, frame: *Frame) !@TypeOf(self) {
    self._proto = try frame._factory.create(CSSTransformComponent{ ._type = typ, ._is_2d = is_2d });
    return self;
}

pub const CSSTranslate = struct {
    _proto: *CSSTransformComponent,
    _x: *Numeric,
    _y: *Numeric,
    _z: *Numeric,

    fn create(x: *Numeric, y: *Numeric, z: ?*Numeric, frame: *Frame) !*CSSTranslate {
        const self = try frame._factory.create(CSSTranslate{ ._proto = undefined, ._x = x, ._y = y, ._z = z orelse try zero("px", frame) });
        return attach(self, .{ .translate = self }, z == null, frame);
    }

    pub fn init(x: *Numeric, y: *Numeric, z: ?*Numeric, frame: *Frame) !*CSSTranslate {
        return create(x, y, z, frame);
    }

    pub fn getX(self: *const CSSTranslate) *Numeric {
        return self._x;
    }
    pub fn setX(self: *CSSTranslate, value: *Numeric) void {
        self._x = value;
    }
    pub fn getY(self: *const CSSTranslate) *Numeric {
        return self._y;
    }
    pub fn setY(self: *CSSTranslate, value: *Numeric) void {
        self._y = value;
    }
    pub fn getZ(self: *const CSSTranslate) *Numeric {
        return self._z;
    }
    pub fn setZ(self: *CSSTranslate, value: *Numeric) void {
        self._z = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSTranslate);
        pub const Meta = struct {
            pub const name = "CSSTranslate";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSTranslate.init, .{});
        pub const x = bridge.accessor(CSSTranslate.getX, CSSTranslate.setX, .{});
        pub const y = bridge.accessor(CSSTranslate.getY, CSSTranslate.setY, .{});
        pub const z = bridge.accessor(CSSTranslate.getZ, CSSTranslate.setZ, .{});
    };
};

pub const CSSRotate = struct {
    _proto: *CSSTransformComponent,
    _x: *Numeric,
    _y: *Numeric,
    _z: *Numeric,
    _angle: *Numeric,

    fn create(axis: ?[3]*Numeric, angle: *Numeric, frame: *Frame) !*CSSRotate {
        const resolved = axis orelse [3]*Numeric{
            try zero("number", frame),
            try zero("number", frame),
            (try numeric.CSSUnitValue.init(1, "number", frame))._proto,
        };
        const self = try frame._factory.create(CSSRotate{ ._proto = undefined, ._x = resolved[0], ._y = resolved[1], ._z = resolved[2], ._angle = angle });
        return attach(self, .{ .rotate = self }, axis == null, frame);
    }

    /// new CSSRotate(angle) or new CSSRotate(x, y, z, angle)
    pub fn init(first: js.Value, y: ?js.Value, z: ?js.Value, angle: ?js.Value, frame: *Frame) !*CSSRotate {
        const local = frame.js.local orelse return error.NotHandled;
        if (y == null) return create(null, try local.jsValueToZig(*Numeric, first), frame);
        const last = angle orelse return error.TypeError;
        return create(.{
            try Numeric.from(first, frame),
            try Numeric.from(y.?, frame),
            try Numeric.from(z orelse return error.TypeError, frame),
        }, try local.jsValueToZig(*Numeric, last), frame);
    }

    pub fn getX(self: *const CSSRotate) *Numeric {
        return self._x;
    }
    pub fn setX(self: *CSSRotate, value: js.Value, frame: *Frame) !void {
        self._x = try Numeric.from(value, frame);
    }
    pub fn getY(self: *const CSSRotate) *Numeric {
        return self._y;
    }
    pub fn setY(self: *CSSRotate, value: js.Value, frame: *Frame) !void {
        self._y = try Numeric.from(value, frame);
    }
    pub fn getZ(self: *const CSSRotate) *Numeric {
        return self._z;
    }
    pub fn setZ(self: *CSSRotate, value: js.Value, frame: *Frame) !void {
        self._z = try Numeric.from(value, frame);
    }
    pub fn getAngle(self: *const CSSRotate) *Numeric {
        return self._angle;
    }
    pub fn setAngle(self: *CSSRotate, value: *Numeric) void {
        self._angle = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSRotate);
        pub const Meta = struct {
            pub const name = "CSSRotate";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSRotate.init, .{});
        pub const x = bridge.accessor(CSSRotate.getX, CSSRotate.setX, .{});
        pub const y = bridge.accessor(CSSRotate.getY, CSSRotate.setY, .{});
        pub const z = bridge.accessor(CSSRotate.getZ, CSSRotate.setZ, .{});
        pub const angle = bridge.accessor(CSSRotate.getAngle, CSSRotate.setAngle, .{});
    };
};

pub const CSSScale = struct {
    _proto: *CSSTransformComponent,
    _x: *Numeric,
    _y: *Numeric,
    _z: *Numeric,

    fn create(x: *Numeric, y: *Numeric, z: ?*Numeric, frame: *Frame) !*CSSScale {
        const self = try frame._factory.create(CSSScale{
            ._proto = undefined,
            ._x = x,
            ._y = y,
            ._z = z orelse (try numeric.CSSUnitValue.init(1, "number", frame))._proto,
        });
        return attach(self, .{ .scale = self }, z == null, frame);
    }

    pub fn init(x: js.Value, y: js.Value, z: ?js.Value, frame: *Frame) !*CSSScale {
        return create(
            try Numeric.from(x, frame),
            try Numeric.from(y, frame),
            if (z) |value| try Numeric.from(value, frame) else null,
            frame,
        );
    }

    pub fn getX(self: *const CSSScale) *Numeric {
        return self._x;
    }
    pub fn setX(self: *CSSScale, value: js.Value, frame: *Frame) !void {
        self._x = try Numeric.from(value, frame);
    }
    pub fn getY(self: *const CSSScale) *Numeric {
        return self._y;
    }
    pub fn setY(self: *CSSScale, value: js.Value, frame: *Frame) !void {
        self._y = try Numeric.from(value, frame);
    }
    pub fn getZ(self: *const CSSScale) *Numeric {
        return self._z;
    }
    pub fn setZ(self: *CSSScale, value: js.Value, frame: *Frame) !void {
        self._z = try Numeric.from(value, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSScale);
        pub const Meta = struct {
            pub const name = "CSSScale";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSScale.init, .{});
        pub const x = bridge.accessor(CSSScale.getX, CSSScale.setX, .{});
        pub const y = bridge.accessor(CSSScale.getY, CSSScale.setY, .{});
        pub const z = bridge.accessor(CSSScale.getZ, CSSScale.setZ, .{});
    };
};

pub const CSSSkew = struct {
    _proto: *CSSTransformComponent,
    _ax: *Numeric,
    _ay: *Numeric,

    fn create(ax: *Numeric, ay: *Numeric, frame: *Frame) !*CSSSkew {
        const self = try frame._factory.create(CSSSkew{ ._proto = undefined, ._ax = ax, ._ay = ay });
        return attach(self, .{ .skew = self }, true, frame);
    }

    pub fn init(ax: *Numeric, ay: *Numeric, frame: *Frame) !*CSSSkew {
        return create(ax, ay, frame);
    }

    pub fn getAx(self: *const CSSSkew) *Numeric {
        return self._ax;
    }
    pub fn setAx(self: *CSSSkew, value: *Numeric) void {
        self._ax = value;
    }
    pub fn getAy(self: *const CSSSkew) *Numeric {
        return self._ay;
    }
    pub fn setAy(self: *CSSSkew, value: *Numeric) void {
        self._ay = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSSkew);
        pub const Meta = struct {
            pub const name = "CSSSkew";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSSkew.init, .{});
        pub const ax = bridge.accessor(CSSSkew.getAx, CSSSkew.setAx, .{});
        pub const ay = bridge.accessor(CSSSkew.getAy, CSSSkew.setAy, .{});
    };
};

pub const CSSSkewX = struct {
    _proto: *CSSTransformComponent,
    _ax: *Numeric,

    fn create(ax: *Numeric, frame: *Frame) !*CSSSkewX {
        const self = try frame._factory.create(CSSSkewX{ ._proto = undefined, ._ax = ax });
        return attach(self, .{ .skew_x = self }, true, frame);
    }

    pub fn init(ax: *Numeric, frame: *Frame) !*CSSSkewX {
        return create(ax, frame);
    }

    pub fn getAx(self: *const CSSSkewX) *Numeric {
        return self._ax;
    }
    pub fn setAx(self: *CSSSkewX, value: *Numeric) void {
        self._ax = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSSkewX);
        pub const Meta = struct {
            pub const name = "CSSSkewX";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSSkewX.init, .{});
        pub const ax = bridge.accessor(CSSSkewX.getAx, CSSSkewX.setAx, .{});
    };
};

pub const CSSSkewY = struct {
    _proto: *CSSTransformComponent,
    _ay: *Numeric,

    fn create(ay: *Numeric, frame: *Frame) !*CSSSkewY {
        const self = try frame._factory.create(CSSSkewY{ ._proto = undefined, ._ay = ay });
        return attach(self, .{ .skew_y = self }, true, frame);
    }

    pub fn init(ay: *Numeric, frame: *Frame) !*CSSSkewY {
        return create(ay, frame);
    }

    pub fn getAy(self: *const CSSSkewY) *Numeric {
        return self._ay;
    }
    pub fn setAy(self: *CSSSkewY, value: *Numeric) void {
        self._ay = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSSkewY);
        pub const Meta = struct {
            pub const name = "CSSSkewY";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSSkewY.init, .{});
        pub const ay = bridge.accessor(CSSSkewY.getAy, CSSSkewY.setAy, .{});
    };
};

pub const CSSPerspective = struct {
    _proto: *CSSTransformComponent,
    _length: *Numeric,

    fn create(length: *Numeric, frame: *Frame) !*CSSPerspective {
        const self = try frame._factory.create(CSSPerspective{ ._proto = undefined, ._length = length });
        return attach(self, .{ .perspective = self }, false, frame);
    }

    pub fn init(length: *Numeric, frame: *Frame) !*CSSPerspective {
        return create(length, frame);
    }

    pub fn getLength(self: *const CSSPerspective) *Numeric {
        return self._length;
    }
    pub fn setLength(self: *CSSPerspective, value: *Numeric) void {
        self._length = value;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSPerspective);
        pub const Meta = struct {
            pub const name = "CSSPerspective";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSPerspective.init, .{});
        pub const length = bridge.accessor(CSSPerspective.getLength, CSSPerspective.setLength, .{});
    };
};

pub const CSSMatrixComponent = struct {
    _proto: *CSSTransformComponent,
    _matrix: *DOMMatrixReadOnly,

    const Options = struct {
        is2D: ?bool = null,
    };

    /// Copy `source` into a matrix that lives as long as the frame. It holds one
    /// permanent reference, so JS wrapper finalizers never release the arena.
    fn create(source: *const DOMMatrixReadOnly, is_2d: bool, frame: *Frame) !*CSSMatrixComponent {
        const matrix = try frame.arena.create(DOMMatrixReadOnly);
        const mutable = try frame.arena.create(DOMMatrix);
        matrix.* = .{ ._rc = .{}, ._arena = frame.arena, ._type = .{ .mutable = mutable }, ._m = source._m, ._is_2d = source._is_2d };
        mutable.* = .{ ._proto = matrix };
        matrix.acquireRef();
        const self = try frame._factory.create(CSSMatrixComponent{ ._proto = undefined, ._matrix = matrix });
        return attach(self, .{ .matrix = self }, is_2d, frame);
    }

    pub fn init(matrix: *DOMMatrixReadOnly, options: ?Options, frame: *Frame) !*CSSMatrixComponent {
        const is_2d = if (options) |o| o.is2D orelse matrix._is_2d else matrix._is_2d;
        return create(matrix, is_2d, frame);
    }

    pub fn getMatrix(self: *const CSSMatrixComponent) *DOMMatrixReadOnly {
        return self._matrix;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSMatrixComponent);
        pub const Meta = struct {
            pub const name = "CSSMatrixComponent";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSMatrixComponent.init, .{});
        pub const matrix = bridge.accessor(CSSMatrixComponent.getMatrix, null, .{});
    };
};
