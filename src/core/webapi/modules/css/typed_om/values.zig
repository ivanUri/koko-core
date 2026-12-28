//! CSS Typed OM: CSSStyleValue and its non-numeric subclasses.
//! https://drafts.css-houdini.org/css-typed-om/#stylevalue-objects

const std = @import("std");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const numeric = @import("numeric.zig");
const transform = @import("transform.zig");

pub fn registerTypes() []const type {
    return &.{ StyleValue, CSSKeywordValue, CSSUnparsedValue, CSSVariableReferenceValue, CSSImageValue };
}

const whitespace = &std.ascii.whitespace;

pub const StyleValue = struct {
    _type: Type,
    /// Serialization of values that have no more specific representation.
    _text: []const u8 = "",

    pub const Type = union(enum) {
        plain,
        numeric: *numeric.CSSNumericValue,
        keyword: *CSSKeywordValue,
        unparsed: *CSSUnparsedValue,
        image: *CSSImageValue,
        transform: *transform.CSSTransformValue,
    };

    pub fn write(self: *const StyleValue, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        switch (self._type) {
            .plain, .image => try writer.writeAll(self._text),
            .numeric => |n| try n.write(writer, false),
            .keyword => |k| try writer.writeAll(k._value),
            .unparsed => |u| try u.write(writer),
            .transform => |t| try t.write(writer),
        }
    }

    pub fn toString(self: *const StyleValue, frame: *Frame) ![]const u8 {
        var out = std.Io.Writer.Allocating.init(frame.call_arena);
        try self.write(&out.writer);
        return out.written();
    }

    pub fn parse(property: []const u8, text: []const u8, frame: *Frame) !*StyleValue {
        const items = try splitList(text, frame);
        return fromText(property, items[0], frame);
    }

    pub fn parseAll(property: []const u8, text: []const u8, frame: *Frame) ![]const *StyleValue {
        const items = try splitList(text, frame);
        const result = try frame.call_arena.alloc(*StyleValue, items.len);
        for (items, result) |item, *out| out.* = try fromText(property, item, frame);
        return result;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(StyleValue);
        pub const Meta = struct {
            pub const name = "CSSStyleValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const toString = bridge.function(StyleValue.toString, .{});
        pub const parse = bridge.function(StyleValue.parse, .{ .static = true, .dom_exception = true });
        pub const parseAll = bridge.function(StyleValue.parseAll, .{ .static = true, .dom_exception = true });
    };
};

pub fn newStyle(typ: StyleValue.Type, text: []const u8, frame: *Frame) !*StyleValue {
    return frame._factory.create(StyleValue{ ._type = typ, ._text = text });
}

/// Split a comma-separated list at the top level.
pub fn splitList(text: []const u8, frame: *Frame) ![]const []const u8 {
    var items: std.ArrayList([]const u8) = .empty;
    var depth: usize = 0;
    var quote: u8 = 0;
    var start: usize = 0;
    for (text, 0..) |c, i| {
        if (quote != 0) {
            if (c == quote and text[i - 1] != '\\') quote = 0;
            continue;
        }
        switch (c) {
            '"', '\'' => quote = c,
            '(' => depth += 1,
            ')' => depth -|= 1,
            ',' => if (depth == 0) {
                try items.append(frame.call_arena, std.mem.trim(u8, text[start..i], whitespace));
                start = i + 1;
            },
            else => {},
        }
    }
    try items.append(frame.call_arena, std.mem.trim(u8, text[start..], whitespace));
    return items.items;
}

fn isIdentifier(text: []const u8) bool {
    if (text.len == 0 or std.ascii.isDigit(text[0])) return false;
    for (text) |c| {
        if (!std.ascii.isAlphanumeric(c) and c != '-' and c != '_' and c < 0x80) return false;
    }
    return true;
}

/// The most specific value object for one declared value of `property`.
pub fn fromText(property: []const u8, raw: []const u8, frame: *Frame) !*StyleValue {
    const text = std.mem.trim(u8, raw, whitespace);
    if (text.len == 0) return error.TypeError;

    if (std.mem.indexOf(u8, text, "var(") != null or std.mem.startsWith(u8, property, "--")) {
        return (try CSSUnparsedValue.parse(text, frame))._proto;
    }
    if (numeric.parseText(text, frame)) |value| {
        return value._proto;
    } else |err| if (err == error.OutOfMemory) return err;

    if (isIdentifier(text)) {
        return (try CSSKeywordValue.init(text, frame))._proto;
    }
    if (std.ascii.eqlIgnoreCase(property, "transform")) {
        if (transform.CSSTransformValue.parse(text, frame)) |value| {
            return value._proto;
        } else |err| if (err == error.OutOfMemory) return err;
    }
    const owned = try frame.dupeString(text);
    if (std.mem.startsWith(u8, text, "url(")) {
        const image = try frame._factory.create(CSSImageValue{ ._proto = undefined });
        image._proto = try newStyle(.{ .image = image }, owned, frame);
        return image._proto;
    }
    return newStyle(.plain, owned, frame);
}

pub const CSSKeywordValue = struct {
    _proto: *StyleValue,
    _value: []const u8,

    pub fn init(value: []const u8, frame: *Frame) !*CSSKeywordValue {
        if (value.len == 0) return error.TypeError;
        const self = try frame._factory.create(CSSKeywordValue{ ._proto = undefined, ._value = try frame.dupeString(value) });
        self._proto = try newStyle(.{ .keyword = self }, "", frame);
        return self;
    }

    pub fn getValue(self: *const CSSKeywordValue) []const u8 {
        return self._value;
    }
    pub fn setValue(self: *CSSKeywordValue, value: []const u8, frame: *Frame) !void {
        if (value.len == 0) return error.TypeError;
        self._value = try frame.dupeString(value);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSKeywordValue);
        pub const Meta = struct {
            pub const name = "CSSKeywordValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSKeywordValue.init, .{});
        pub const value = bridge.accessor(CSSKeywordValue.getValue, CSSKeywordValue.setValue, .{});
    };
};

pub const CSSUnparsedValue = struct {
    _proto: *StyleValue,
    _parts: []const Part,

    const Part = union(enum) {
        text: []const u8,
        variable: *CSSVariableReferenceValue,
    };

    fn create(parts: []const Part, frame: *Frame) !*CSSUnparsedValue {
        const self = try frame._factory.create(CSSUnparsedValue{ ._proto = undefined, ._parts = parts });
        self._proto = try newStyle(.{ .unparsed = self }, "", frame);
        return self;
    }

    /// new CSSUnparsedValue(sequence of strings and variable references)
    pub fn init(members: js.Value, frame: *Frame) !*CSSUnparsedValue {
        const local = frame.js.local orelse return error.NotHandled;
        if (!members.isArray()) return error.TypeError;
        const array = members.toArray();
        const parts = try frame.arena.alloc(Part, array.len());
        for (parts, 0..) |*part, i| {
            const member = try array.get(@intCast(i));
            part.* = if (member.isObject())
                .{ .variable = try local.jsValueToZig(*CSSVariableReferenceValue, member) }
            else
                .{ .text = try frame.dupeString(try local.jsValueToZig([]const u8, member)) };
        }
        return create(parts, frame);
    }

    /// Split a token stream around its var() references.
    pub fn parse(text: []const u8, frame: *Frame) anyerror!*CSSUnparsedValue {
        var parts: std.ArrayList(Part) = .empty;
        var start: usize = 0;
        while (std.mem.indexOfPos(u8, text, start, "var(")) |found| {
            var depth: usize = 0;
            var end = found + 3;
            while (end < text.len) : (end += 1) {
                if (text[end] == '(') depth += 1;
                if (text[end] == ')') {
                    depth -= 1;
                    if (depth == 0) break;
                }
            }
            if (end == text.len) return error.SyntaxError;
            if (found > start) try parts.append(frame.arena, .{ .text = try frame.dupeString(text[start..found]) });

            const inner = text[found + 4 .. end];
            const comma = std.mem.indexOfScalar(u8, inner, ',');
            const name = std.mem.trim(u8, inner[0 .. comma orelse inner.len], whitespace);
            const fallback = if (comma) |at| try parse(inner[at + 1 ..], frame) else null;
            try parts.append(frame.arena, .{ .variable = try CSSVariableReferenceValue.create(name, fallback, frame) });
            start = end + 1;
        }
        if (start < text.len) try parts.append(frame.arena, .{ .text = try frame.dupeString(text[start..]) });
        return create(parts.items, frame);
    }

    pub fn write(self: *const CSSUnparsedValue, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        for (self._parts) |part| {
            switch (part) {
                .text => |t| try writer.writeAll(t),
                .variable => |v| {
                    try writer.print("var({s}", .{v._variable});
                    if (v._fallback) |fallback| {
                        try writer.writeByte(',');
                        try fallback.write(writer);
                    }
                    try writer.writeByte(')');
                },
            }
        }
    }

    pub fn getLength(self: *const CSSUnparsedValue) u32 {
        return @intCast(self._parts.len);
    }

    fn indexedGet(self: *CSSUnparsedValue, index: usize, frame: *Frame) !js.Value {
        if (index >= self._parts.len) return error.NotHandled;
        const local = frame.js.local orelse return error.NotHandled;
        return switch (self._parts[index]) {
            .text => |t| local.zigValueToJs(t, .{}),
            .variable => |v| local.zigValueToJs(v, .{}),
        };
    }

    fn getIndexes(self: *CSSUnparsedValue, frame: *Frame) !js.Array {
        var array = frame.js.local.?.newArray(self.getLength());
        for (0..self._parts.len) |i| {
            _ = try array.set(@intCast(i), i, .{});
        }
        return array;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSUnparsedValue);
        pub const Meta = struct {
            pub const name = "CSSUnparsedValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSUnparsedValue.init, .{ .dom_exception = true });
        pub const length = bridge.accessor(CSSUnparsedValue.getLength, null, .{});
        pub const @"[]" = bridge.indexed(CSSUnparsedValue.indexedGet, CSSUnparsedValue.getIndexes, .{ .null_as_undefined = true });
    };
};

pub const CSSVariableReferenceValue = struct {
    _variable: []const u8,
    _fallback: ?*CSSUnparsedValue,

    fn create(variable: []const u8, fallback: ?*CSSUnparsedValue, frame: *Frame) !*CSSVariableReferenceValue {
        if (!std.mem.startsWith(u8, variable, "--")) return error.TypeError;
        return frame._factory.create(CSSVariableReferenceValue{ ._variable = try frame.dupeString(variable), ._fallback = fallback });
    }

    pub fn init(variable: []const u8, fallback: ?*CSSUnparsedValue, frame: *Frame) !*CSSVariableReferenceValue {
        return create(variable, fallback, frame);
    }

    pub fn getVariable(self: *const CSSVariableReferenceValue) []const u8 {
        return self._variable;
    }
    pub fn setVariable(self: *CSSVariableReferenceValue, variable: []const u8, frame: *Frame) !void {
        if (!std.mem.startsWith(u8, variable, "--")) return error.TypeError;
        self._variable = try frame.dupeString(variable);
    }
    pub fn getFallback(self: *const CSSVariableReferenceValue) ?*CSSUnparsedValue {
        return self._fallback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSVariableReferenceValue);
        pub const Meta = struct {
            pub const name = "CSSVariableReferenceValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(CSSVariableReferenceValue.init, .{ .dom_exception = true });
        pub const variable = bridge.accessor(CSSVariableReferenceValue.getVariable, CSSVariableReferenceValue.setVariable, .{});
        pub const fallback = bridge.accessor(CSSVariableReferenceValue.getFallback, null, .{});
    };
};

/// Images only come from parsing; they cannot be constructed.
pub const CSSImageValue = struct {
    _proto: *StyleValue,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CSSImageValue);
        pub const Meta = struct {
            pub const name = "CSSImageValue";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
    };
};
