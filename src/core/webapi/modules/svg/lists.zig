// The SVG list interfaces. A list is a live view of one attribute: it reparses
// when the attribute changes underneath it, and writes the attribute back when
// the list or one of its items changes.
// https://svgwg.org/svg2-draft/types.html#ListInterfaces

const std = @import("std");
const js = @import("../../../js/js.zig");

const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const Matrix = @import("../dom/DOMMatrixReadOnly.zig");
const Number = @import("Number.zig");
const cache = @import("cache.zig");
const geometry = @import("geometry.zig");
const values = @import("values.zig");

fn List(comptime Codec: type) type {
    return struct {
        const Self = @This();
        pub const Item = Codec.Item;

        _element: *Element,
        _attr: []const u8,
        _read_only: bool = false,
        _items: std.ArrayListUnmanaged(*Item) = .empty,
        /// The attribute value `_items` reflects.
        _source: ?[]const u8 = null,

        pub fn of(element: *Element, comptime attribute: []const u8, read_only: bool, frame: *Frame) !*Self {
            const value: Self = .{ ._element = element, ._attr = attribute, ._read_only = read_only };
            if (read_only) return cache.get(Self, element, attribute ++ " anim", value, frame);
            return cache.get(Self, element, attribute, value, frame);
        }

        pub fn items(self: *Self, frame: *Frame) ![]*Item {
            const current = values.attr(self._element, self._attr) orelse "";
            if (self._source) |source| {
                if (std.mem.eql(u8, source, current)) return self._items.items;
            }
            for (self._items.items) |item| detach(item);
            self._items.clearRetainingCapacity();
            try Codec.parse(current, self._element, &self._items, frame);
            for (self._items.items) |item| self.attach(item);
            self._source = try frame.arena.dupe(u8, current);
            return self._items.items;
        }

        fn attach(self: *Self, item: *Item) void {
            item._read_only = self._read_only;
            item._hook = if (self._read_only) null else .{ .ctx = self, .commit = commitHook };
        }

        fn detach(item: *Item) void {
            item._read_only = false;
            item._hook = null;
        }

        /// An item already in a list is inserted as a copy.
        fn adopt(self: *Self, item: *Item, frame: *Frame) !*Item {
            const owned = if (item._hook != null or item._read_only) try Codec.copy(item, frame) else item;
            self.attach(owned);
            return owned;
        }

        fn commitHook(ctx: *anyopaque, frame: *Frame) anyerror!void {
            const self: *Self = @ptrCast(@alignCast(ctx));
            return self.commit(frame);
        }

        fn commit(self: *Self, frame: *Frame) !void {
            var out = std.Io.Writer.Allocating.init(frame.call_arena);
            for (self._items.items, 0..) |item, i| {
                if (i != 0) try out.writer.writeByte(' ');
                try Codec.write(item, &out.writer);
            }
            self._source = try frame.arena.dupe(u8, out.written());
            try values.setAttr(self._element, self._attr, out.written(), frame);
        }

        fn writable(self: *const Self) !void {
            if (self._read_only) return error.NoModificationAllowed;
        }

        pub fn getLength(self: *Self, frame: *Frame) !u32 {
            return @intCast((try self.items(frame)).len);
        }

        pub fn clear(self: *Self, frame: *Frame) !void {
            try self.writable();
            for (try self.items(frame)) |item| detach(item);
            self._items.clearRetainingCapacity();
            try self.commit(frame);
        }

        pub fn initialize(self: *Self, item: *Item, frame: *Frame) !*Item {
            try self.writable();
            const owned = if (item._hook != null or item._read_only) try Codec.copy(item, frame) else item;
            for (try self.items(frame)) |old| detach(old);
            self._items.clearRetainingCapacity();
            self.attach(owned);
            try self._items.append(frame.arena, owned);
            try self.commit(frame);
            return owned;
        }

        pub fn getItem(self: *Self, index: u32, frame: *Frame) !*Item {
            const list = try self.items(frame);
            if (index >= list.len) return error.IndexSizeError;
            return list[index];
        }

        pub fn insertItemBefore(self: *Self, item: *Item, index: u32, frame: *Frame) !*Item {
            try self.writable();
            const list = try self.items(frame);
            const owned = try self.adopt(item, frame);
            try self._items.insert(frame.arena, @min(index, list.len), owned);
            try self.commit(frame);
            return owned;
        }

        pub fn replaceItem(self: *Self, item: *Item, index: u32, frame: *Frame) !*Item {
            try self.writable();
            const list = try self.items(frame);
            if (index >= list.len) return error.IndexSizeError;
            const owned = try self.adopt(item, frame);
            detach(self._items.items[index]);
            self._items.items[index] = owned;
            try self.commit(frame);
            return owned;
        }

        pub fn removeItem(self: *Self, index: u32, frame: *Frame) !*Item {
            try self.writable();
            const list = try self.items(frame);
            if (index >= list.len) return error.IndexSizeError;
            const removed = self._items.orderedRemove(index);
            detach(removed);
            try self.commit(frame);
            return removed;
        }

        pub fn appendItem(self: *Self, item: *Item, frame: *Frame) !*Item {
            try self.writable();
            _ = try self.items(frame);
            const owned = try self.adopt(item, frame);
            try self._items.append(frame.arena, owned);
            try self.commit(frame);
            return owned;
        }

        fn indexedGet(self: *Self, index: usize, frame: *Frame) !*Item {
            const list = try self.items(frame);
            if (index >= list.len) return error.NotHandled;
            return list[index];
        }

        fn getIndexes(self: *Self, frame: *Frame) !js.Array {
            const len = try self.getLength(frame);
            var arr = frame.js.local.?.newArray(len);
            for (0..len) |i| {
                _ = try arr.set(@intCast(i), i, .{});
            }
            return arr;
        }

        pub const JsApi = Codec.Api(Self);
    };
}

fn ListApi(comptime T: type, comptime interface: []const u8) type {
    return struct {
        pub const bridge = js.Bridge(T);

        pub const Meta = struct {
            pub const name = interface;
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const length = bridge.accessor(T.getLength, null, .{});
        pub const numberOfItems = bridge.accessor(T.getLength, null, .{});
        pub const @"[]" = bridge.indexed(T.indexedGet, T.getIndexes, .{ .null_as_undefined = true });
        pub const clear = bridge.function(T.clear, .{ .dom_exception = true });
        pub const initialize = bridge.function(T.initialize, .{ .dom_exception = true });
        pub const getItem = bridge.function(T.getItem, .{ .dom_exception = true });
        pub const insertItemBefore = bridge.function(T.insertItemBefore, .{ .dom_exception = true });
        pub const replaceItem = bridge.function(T.replaceItem, .{ .dom_exception = true });
        pub const removeItem = bridge.function(T.removeItem, .{ .dom_exception = true });
        pub const appendItem = bridge.function(T.appendItem, .{ .dom_exception = true });
    };
}

const LengthCodec = struct {
    pub const Item = values.Length;

    fn parse(text: []const u8, element: *Element, out: *std.ArrayListUnmanaged(*Item), frame: *Frame) !void {
        var it = std.mem.tokenizeAny(u8, text, " \t\r\n,");
        while (it.next()) |token| {
            const quantity = values.Quantity.parse(token) orelse return;
            try out.append(frame.arena, try frame._factory.create(Item{ ._detached = quantity, ._context = element }));
        }
    }

    fn write(item: *const Item, writer: *std.Io.Writer) !void {
        const q = item.quantity();
        try writer.print("{d}{s}", .{ q.value, q.unit.suffix() });
    }

    fn copy(item: *const Item, frame: *Frame) !*Item {
        return frame._factory.create(Item{ ._detached = item.quantity(), ._context = item._element orelse item._context });
    }

    fn Api(comptime T: type) type {
        return ListApi(T, "SVGLengthList");
    }
};

const NumberCodec = struct {
    pub const Item = Number;

    fn parse(text: []const u8, _: *Element, out: *std.ArrayListUnmanaged(*Item), frame: *Frame) !void {
        var s: geometry.Scanner = .{ .input = text };
        while (s.number()) |value| {
            try out.append(frame.arena, try frame._factory.create(Item{ ._value = @floatCast(value) }));
        }
    }

    fn write(item: *const Item, writer: *std.Io.Writer) !void {
        try writer.print("{d}", .{item._value});
    }

    fn copy(item: *const Item, frame: *Frame) !*Item {
        return frame._factory.create(Item{ ._value = item._value });
    }

    fn Api(comptime T: type) type {
        return ListApi(T, "SVGNumberList");
    }
};

const PointCodec = struct {
    pub const Item = values.Point;

    fn parse(text: []const u8, _: *Element, out: *std.ArrayListUnmanaged(*Item), frame: *Frame) !void {
        var s: geometry.Scanner = .{ .input = text };
        while (true) {
            const x = s.number() orelse return;
            const y = s.number() orelse return;
            try out.append(frame.arena, try Item.init(x, y, frame));
        }
    }

    fn write(item: *const Item, writer: *std.Io.Writer) !void {
        try writer.print("{d},{d}", .{ item._x, item._y });
    }

    fn copy(item: *const Item, frame: *Frame) !*Item {
        return Item.init(item._x, item._y, frame);
    }

    fn Api(comptime T: type) type {
        return ListApi(T, "SVGPointList");
    }
};

const TransformCodec = struct {
    pub const Item = values.Transform;

    fn parse(text: []const u8, _: *Element, out: *std.ArrayListUnmanaged(*Item), frame: *Frame) !void {
        var it = geometry.TransformIterator.init(text);
        while (it.next()) |item| try out.append(frame.arena, try Item.create(item, frame));
    }

    fn write(item: *const Item, writer: *std.Io.Writer) !void {
        try item._item.write(writer);
    }

    fn copy(item: *const Item, frame: *Frame) !*Item {
        return Item.create(item._item, frame);
    }

    fn createFromMatrix(_: *TransformList, matrix_: ?Matrix.DOMMatrixInit, frame: *Frame) !*Item {
        return Item.create(.{ .matrix = try values.affineFromInit(matrix_) }, frame);
    }

    /// Replace the list with the single equivalent matrix transform.
    fn consolidate(self: *TransformList, frame: *Frame) !?*Item {
        const list = try self.items(frame);
        if (list.len == 0) return null;
        var matrix: geometry.Affine = .{};
        for (list) |item| matrix = matrix.multiply(item._item.matrix);
        return try self.initialize(try Item.create(.{ .matrix = matrix }, frame), frame);
    }

    fn Api(comptime T: type) type {
        const Base = ListApi(T, "SVGTransformList");
        return struct {
            pub const bridge = Base.bridge;
            pub const Meta = Base.Meta;
            pub const length = Base.length;
            pub const numberOfItems = Base.numberOfItems;
            pub const @"[]" = Base.@"[]";
            pub const clear = Base.clear;
            pub const initialize = Base.initialize;
            pub const getItem = Base.getItem;
            pub const insertItemBefore = Base.insertItemBefore;
            pub const replaceItem = Base.replaceItem;
            pub const removeItem = Base.removeItem;
            pub const appendItem = Base.appendItem;
            pub const createSVGTransformFromMatrix = bridge.function(createFromMatrix, .{});
            pub const consolidate = bridge.function(TransformCodec.consolidate, .{ .dom_exception = true });
        };
    }
};

pub const LengthList = List(LengthCodec);
pub const NumberList = List(NumberCodec);
pub const PointList = List(PointCodec);
pub const TransformList = List(TransformCodec);

/// `SVGStringList`: the items are the tokens of the attribute themselves.
pub const StringList = struct {
    _element: *Element,
    _attr: []const u8,
    _separator: u8,

    pub fn of(element: *Element, comptime attribute: []const u8, separator: u8, frame: *Frame) !*StringList {
        return cache.get(StringList, element, attribute, .{ ._element = element, ._attr = attribute, ._separator = separator }, frame);
    }

    fn tokens(self: *const StringList, frame: *Frame) !std.ArrayListUnmanaged([]const u8) {
        var out: std.ArrayListUnmanaged([]const u8) = .empty;
        const text = values.attr(self._element, self._attr) orelse return out;
        var it = std.mem.tokenizeAny(u8, text, if (self._separator == ',') "," else " \t\r\n");
        while (it.next()) |token| {
            const value = values.trim(token);
            if (value.len != 0) try out.append(frame.call_arena, try frame.call_arena.dupe(u8, value));
        }
        return out;
    }

    fn commit(self: *StringList, list: []const []const u8, frame: *Frame) !void {
        const separator: []const u8 = if (self._separator == ',') ", " else " ";
        try values.setAttr(self._element, self._attr, try std.mem.join(frame.call_arena, separator, list), frame);
    }

    pub fn getLength(self: *StringList, frame: *Frame) !u32 {
        return @intCast((try self.tokens(frame)).items.len);
    }

    pub fn clear(self: *StringList, frame: *Frame) !void {
        try self.commit(&.{}, frame);
    }

    pub fn initialize(self: *StringList, value: []const u8, frame: *Frame) ![]const u8 {
        try self.commit(&.{value}, frame);
        return value;
    }

    pub fn getItem(self: *StringList, index: u32, frame: *Frame) ![]const u8 {
        const list = try self.tokens(frame);
        if (index >= list.items.len) return error.IndexSizeError;
        return list.items[index];
    }

    pub fn insertItemBefore(self: *StringList, value: []const u8, index: u32, frame: *Frame) ![]const u8 {
        var list = try self.tokens(frame);
        try list.insert(frame.call_arena, @min(index, list.items.len), value);
        try self.commit(list.items, frame);
        return value;
    }

    pub fn replaceItem(self: *StringList, value: []const u8, index: u32, frame: *Frame) ![]const u8 {
        const list = try self.tokens(frame);
        if (index >= list.items.len) return error.IndexSizeError;
        list.items[index] = value;
        try self.commit(list.items, frame);
        return value;
    }

    pub fn removeItem(self: *StringList, index: u32, frame: *Frame) ![]const u8 {
        var list = try self.tokens(frame);
        if (index >= list.items.len) return error.IndexSizeError;
        const removed = list.orderedRemove(index);
        try self.commit(list.items, frame);
        return removed;
    }

    pub fn appendItem(self: *StringList, value: []const u8, frame: *Frame) ![]const u8 {
        var list = try self.tokens(frame);
        try list.append(frame.call_arena, value);
        try self.commit(list.items, frame);
        return value;
    }

    fn indexedGet(self: *StringList, index: usize, frame: *Frame) ![]const u8 {
        const list = try self.tokens(frame);
        if (index >= list.items.len) return error.NotHandled;
        return list.items[index];
    }

    fn getIndexes(self: *StringList, frame: *Frame) !js.Array {
        const len = try self.getLength(frame);
        var arr = frame.js.local.?.newArray(len);
        for (0..len) |i| {
            _ = try arr.set(@intCast(i), i, .{});
        }
        return arr;
    }

    pub const JsApi = ListApi(StringList, "SVGStringList");
};

fn Animated(comptime Inner: type, comptime interface: []const u8) type {
    return struct {
        const Self = @This();

        _base: *Inner,
        _anim: *Inner,

        pub fn of(element: *Element, comptime attribute: []const u8, frame: *Frame) !*Self {
            const base = try Inner.of(element, attribute, false, frame);
            const anim = try Inner.of(element, attribute, true, frame);
            return cache.get(Self, element, attribute, .{ ._base = base, ._anim = anim }, frame);
        }

        fn getBaseVal(self: *const Self) *Inner {
            return self._base;
        }

        fn getAnimVal(self: *const Self) *Inner {
            return self._anim;
        }

        pub const JsApi = struct {
            pub const bridge = js.Bridge(Self);

            pub const Meta = struct {
                pub const name = interface;
                pub const prototype_chain = bridge.prototypeChain();
                pub var class_id: bridge.ClassId = undefined;
            };

            pub const baseVal = bridge.accessor(getBaseVal, null, .{});
            pub const animVal = bridge.accessor(getAnimVal, null, .{});
        };
    };
}

pub const AnimatedLengthList = Animated(LengthList, "SVGAnimatedLengthList");
pub const AnimatedNumberList = Animated(NumberList, "SVGAnimatedNumberList");
pub const AnimatedTransformList = Animated(TransformList, "SVGAnimatedTransformList");
