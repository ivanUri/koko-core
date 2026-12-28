//! CSS Typed OM: StylePropertyMapReadOnly / StylePropertyMap.
//! https://drafts.css-houdini.org/css-typed-om/#the-stylepropertymap

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const CSSStyleDeclaration = @import("CSSStyleDeclaration.zig");
const style_value = @import("typed_om/values.zig");

const StyleValue = style_value.StyleValue;
const whitespace = &std.ascii.whitespace;

pub fn registerTypes() []const type {
    return &.{ StylePropertyMapReadOnly, StylePropertyMapReadOnly.Iterator, StylePropertyMap };
}

/// `computedStyleMap()`: a live, read-only view of the computed values.
pub fn computed(element: *Element, frame: *Frame) !*StylePropertyMapReadOnly {
    return frame._factory.create(StylePropertyMapReadOnly{ ._element = element, ._type = .readonly });
}

fn normalizeName(property: []const u8, frame: *Frame) ![]const u8 {
    if (property.len == 0) return error.TypeError;
    if (std.mem.startsWith(u8, property, "--")) return frame.dupeString(property);
    return std.ascii.allocLowerString(frame.call_arena, property);
}

pub const StylePropertyMapReadOnly = struct {
    _element: *Element,
    _type: Type,

    const Type = union(enum) {
        readonly,
        mutable: *StylePropertyMap,
    };

    const Pair = struct { []const u8, []const *StyleValue };

    /// The declaration block this map reads: the inline style for a
    /// StylePropertyMap, otherwise a computed style.
    fn declaration(self: *const StylePropertyMapReadOnly, frame: *Frame) !*CSSStyleDeclaration {
        const owner = self._element.asNode().ownerFrame(frame);
        switch (self._type) {
            .mutable => return (try self._element.getOrCreateStyle(owner)).asCSSStyleDeclaration(),
            .readonly => {
                // Typed OM is a style read, not a layout read. Prepare the
                // cascade snapshot so stylesheet rules are observed.
                _ = owner.styleEngine().prepareForLayout();
                return CSSStyleDeclaration.init(self._element, true, owner, null);
            },
        }
    }

    fn read(self: *const StylePropertyMapReadOnly, name: []const u8, frame: *Frame) ![]const u8 {
        const owner = self._element.asNode().ownerFrame(frame);
        const block = try self.declaration(frame);
        return std.mem.trim(u8, block.getPropertyValue(name, owner), whitespace);
    }

    pub fn get(self: *StylePropertyMapReadOnly, property: []const u8, frame: *Frame) !?*StyleValue {
        const name = try normalizeName(property, frame);
        const text = try self.read(name, frame);
        if (text.len == 0) return null;
        const items = try style_value.splitList(text, frame);
        return try style_value.fromText(name, items[0], frame);
    }

    pub fn getAll(self: *StylePropertyMapReadOnly, property: []const u8, frame: *Frame) ![]const *StyleValue {
        const name = try normalizeName(property, frame);
        const text = try self.read(name, frame);
        if (text.len == 0) return &.{};
        return StyleValue.parseAll(name, text, frame);
    }

    pub fn has(self: *StylePropertyMapReadOnly, property: []const u8, frame: *Frame) !bool {
        const name = try normalizeName(property, frame);
        return (try self.read(name, frame)).len > 0;
    }

    pub fn getSize(self: *StylePropertyMapReadOnly, frame: *Frame) !u32 {
        return (try self.declaration(frame)).length();
    }

    pub fn entries(self: *StylePropertyMapReadOnly, frame: *Frame) !*Iterator {
        const block = try self.declaration(frame);
        const count = block.length();
        const pairs = try frame.arena.alloc(Pair, count);
        for (pairs, 0..) |*pair, i| {
            const name = try frame.dupeString(block.item(@intCast(i)));
            pair.* = .{ name, try self.getAll(name, frame) };
        }
        return Iterator.init(.{ .pairs = pairs }, &frame.js.execution);
    }

    pub const Iterator = @import("../collections/iterator.zig").Entry(struct {
        pairs: []const Pair,
        index: usize = 0,

        pub fn next(self: *@This(), _: *const js.Execution) ?Pair {
            if (self.index >= self.pairs.len) return null;
            defer self.index += 1;
            return self.pairs[self.index];
        }
    }, null);

    pub const JsApi = struct {
        pub const bridge = js.Bridge(StylePropertyMapReadOnly);
        pub const Meta = struct {
            pub const name = "StylePropertyMapReadOnly";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const get = bridge.function(StylePropertyMapReadOnly.get, .{ .null_as_undefined = true, .dom_exception = true });
        pub const getAll = bridge.function(StylePropertyMapReadOnly.getAll, .{ .dom_exception = true });
        pub const has = bridge.function(StylePropertyMapReadOnly.has, .{ .dom_exception = true });
        pub const size = bridge.accessor(StylePropertyMapReadOnly.getSize, null, .{});
        pub const entries = bridge.function(StylePropertyMapReadOnly.entries, .{});
        pub const symbol_iterator = bridge.iterator(StylePropertyMapReadOnly.entries, .{});
    };
};

/// `attributeStyleMap`: the element's inline style.
pub const StylePropertyMap = struct {
    _proto: *StylePropertyMapReadOnly,

    pub fn create(element: *Element, frame: *Frame) !*StylePropertyMap {
        const self = try frame._factory.create(StylePropertyMap{ ._proto = undefined });
        self._proto = try frame._factory.create(StylePropertyMapReadOnly{ ._element = element, ._type = .{ .mutable = self } });
        return self;
    }

    /// Join CSSStyleValue objects and strings into one declaration value.
    fn serialize(name: []const u8, values: []const js.Value, frame: *Frame) ![]const u8 {
        const local = frame.js.local orelse return error.NotHandled;
        var out = std.Io.Writer.Allocating.init(frame.call_arena);
        for (values, 0..) |value, i| {
            if (i > 0) try out.writer.writeAll(", ");
            if (value.isObject()) {
                const typed = try local.jsValueToZig(*StyleValue, value);
                try typed.write(&out.writer);
            } else {
                const text = try local.jsValueToZig([]const u8, value);
                // Validates that the string is usable for this property.
                _ = try style_value.fromText(name, text, frame);
                try out.writer.writeAll(text);
            }
        }
        return out.written();
    }

    fn write(self: *StylePropertyMap, name: []const u8, text: []const u8, frame: *Frame) !void {
        const element = self._proto._element;
        const owner = element.asNode().ownerFrame(frame);
        const style = try element.getOrCreateStyle(owner);
        const previous = try frame.call_arena.dupe(u8, style.getPropertyValue(name, owner));
        _ = try style.removeProperty(name, owner);
        try style.setProperty(name, text, null, owner);
        if (style.getPropertyValue(name, owner).len == 0) {
            // The engine rejected the value: keep the old declaration.
            if (previous.len > 0) try style.setProperty(name, previous, null, owner);
            return error.TypeError;
        }
    }

    pub fn set(self: *StylePropertyMap, property: []const u8, values: []const js.Value, frame: *Frame) !void {
        const name = try normalizeName(property, frame);
        if (values.len == 0) return error.TypeError;
        try self.write(name, try serialize(name, values, frame), frame);
    }

    pub fn append(self: *StylePropertyMap, property: []const u8, values: []const js.Value, frame: *Frame) !void {
        const name = try normalizeName(property, frame);
        if (values.len == 0) return error.TypeError;
        const current = try self._proto.read(name, frame);
        const added = try serialize(name, values, frame);
        const text = if (current.len == 0)
            added
        else
            try std.fmt.allocPrint(frame.call_arena, "{s}, {s}", .{ current, added });
        try self.write(name, text, frame);
    }

    pub fn delete(self: *StylePropertyMap, property: []const u8, frame: *Frame) !void {
        const name = try normalizeName(property, frame);
        const element = self._proto._element;
        const owner = element.asNode().ownerFrame(frame);
        _ = try (try element.getOrCreateStyle(owner)).removeProperty(name, owner);
    }

    pub fn clear(self: *StylePropertyMap, frame: *Frame) !void {
        const element = self._proto._element;
        const owner = element.asNode().ownerFrame(frame);
        try (try element.getOrCreateStyle(owner)).asCSSStyleDeclaration().setCssText("", owner);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(StylePropertyMap);
        pub const Meta = struct {
            pub const name = "StylePropertyMap";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const set = bridge.function(StylePropertyMap.set, .{ .dom_exception = true });
        pub const append = bridge.function(StylePropertyMap.append, .{ .dom_exception = true });
        pub const delete = bridge.function(StylePropertyMap.delete, .{ .dom_exception = true });
        pub const clear = bridge.function(StylePropertyMap.clear, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: CSS Typed OM" {
    try testing.htmlRunner("css/typed_om.html", .{});
    try testing.htmlRunner("css/typed_om_values.html", .{});
}
