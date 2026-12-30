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
const dom_stamp = @import("../../../browser/dom_stamp.zig");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

const Node = @import("../dom/Node.zig");
const Element = @import("../dom/Element.zig");
const GenericIterator = @import("../collections/iterator.zig").Entry;

const String = @import("../../../../support/string.zig").String;
const Allocator = std.mem.Allocator;

const IS_DEBUG = @import("builtin").optimize == .debug;

pub fn registerTypes() []const type {
    return &.{
        Attribute,
        NamedNodeMap,
        NamedNodeMap.Iterator,
        NamedNodeMap.KeyIterator,
        NamedNodeMap.EntryIterator,
    };
}

pub const Attribute = @This();

_proto: *Node,
_name: String,
_value: String,
_namespace: ?String,
_element: ?*Element,

pub fn format(self: *const Attribute, writer: *std.Io.Writer) !void {
    return formatAttribute(self._name, self._value, writer);
}

pub fn getName(self: *const Attribute) String {
    return self._name;
}

pub fn getValue(self: *const Attribute) String {
    return self._value;
}

pub fn setValue(self: *Attribute, data_: ?String, frame: *Frame) !void {
    const data = data_ orelse String.empty;
    const el = self._element orelse {
        self._value = try data.dupe(frame.arena);
        return;
    };
    // this takes ownership of the data
    if (self._namespace) |namespace| {
        try el.setAttributeNS(namespace.str(), self._name.str(), data, frame);
        self._value = (try el.getAttributeNS(namespace.str(), self.getLocalName(), frame)) orelse String.empty;
    } else {
        try el.setAttribute(self._name, data, frame);
        // not the most efficient, but we don't expect this to be called often
        self._value = (try el.getAttribute(self._name, frame)) orelse String.empty;
    }
}

pub fn getNamespaceURI(self: *const Attribute) ?[]const u8 {
    return if (self._namespace) |namespace| namespace.str() else null;
}

pub fn getLocalName(self: *const Attribute) String {
    const name = self._name.str();
    const colon = std.mem.lastIndexOfScalar(u8, name, ':') orelse return self._name;
    return .wrap(name[colon + 1 ..]);
}

pub fn getPrefix(self: *const Attribute) ?[]const u8 {
    const name = self._name.str();
    const colon = std.mem.indexOfScalar(u8, name, ':') orelse return null;
    return name[0..colon];
}

pub fn getOwnerElement(self: *const Attribute) ?*Element {
    return self._element;
}

pub fn isEqualNode(self: *const Attribute, other: *const Attribute) bool {
    return self.getName().eql(other.getName()) and self.getValue().eql(other.getValue());
}

pub fn clone(self: *const Attribute, frame: *Frame) !*Attribute {
    return frame._factory.node(Attribute{
        ._proto = undefined,
        ._element = self._element,
        ._name = self._name,
        ._value = self._value,
        ._namespace = self._namespace,
    });
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Attribute);

    pub const Meta = struct {
        pub const name = "Attr";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const name = bridge.accessor(Attribute.getName, null, .{});
    pub const localName = bridge.accessor(Attribute.getLocalName, null, .{});
    pub const prefix = bridge.accessor(Attribute.getPrefix, null, .{});
    pub const value = bridge.accessor(Attribute.getValue, Attribute.setValue, .{});
    pub const namespaceURI = bridge.accessor(Attribute.getNamespaceURI, null, .{});
    pub const ownerElement = bridge.accessor(Attribute.getOwnerElement, null, .{});
    // DOM defines the legacy specified getter to always return true.
    pub const specified = bridge.accessor(getSpecified, null, .{});
    fn getSpecified(_: *const Attribute) bool {
        return true;
    }
};

// This is what an Element references. It isn't exposed to JavaScript. In
// JavaScript, the element attribute list (el.attributes) is the NamedNodeMap
// which exposes Attributes. It isn't ideal that we have both.
// NamedNodeMap and Attribute are relatively fat and awkward to use. You can
// imagine a page will have tens of thousands of attributes, and it's very likely
// that page will _never_ load a single Attribute. It might get a string value
// from a string key, but it won't load the full Attribute. And, even if it does,
// it will almost certainly load relatively few.
// The main issue with Attribute is that it's a full Node -> EventTarget. It's
// _huge_ for something that's essentially just name=>value.
// That said, we need identity. el.getAttributeNode("id") should return the same
// Attribute value (the same JSValue) when called multiple time, and that gets
// more important when you look at the [hardly every used] el.removeAttributeNode
// and setAttributeNode.
// So, we maintain a lookup, frame._attribute_lookup, to serve as an identity map
// from our internal Entry to a proper Attribute. This is lazily populated
// whenever an Attribute is created. Why not just have an ?*Attribute field
// in our Entry? Because that would require an extra 8 bytes for every single
// attribute in the DOM, and, again, we expect that to almost always be null.
pub const List = struct {
    normalize: bool,
    /// Length of items in `_list`. Not usize to increase memory usage.
    /// Honestly, this is more than enough.
    _len: u32 = 0,
    _list: std.DoublyLinkedList = .{},

    pub fn isEmpty(self: *const List) bool {
        return self._list.first == null;
    }

    pub fn get(self: *const List, name: String, frame: *Frame) !?String {
        const entry = (try self.getEntry(name, frame)) orelse return null;
        return entry._value;
    }

    pub inline fn length(self: *const List) usize {
        return self._len;
    }

    /// Compares 2 attribute lists for equality.
    pub fn eql(self: *List, other: *List) bool {
        if (self.length() != other.length()) {
            return false;
        }

        var iter = self.iterator();
        search: while (iter.next()) |attr| {
            // Iterate over all `other` attributes.
            var other_iter = other.iterator();
            while (other_iter.next()) |other_attr| {
                if (attr.eql(other_attr)) {
                    continue :search; // Found match.
                }
            }
            // Iterated over all `other` and not match.
            return false;
        }
        return true;
    }

    // meant for internal usage, where the name is known to be properly cased
    pub fn getSafe(self: *const List, name: String) ?[]const u8 {
        const entry = self.getEntryWithNormalizedName(name) orelse return null;
        return entry._value.str();
    }

    // meant for internal usage, where the name is known to be properly cased
    pub fn hasSafe(self: *const List, name: String) bool {
        return self.getEntryWithNormalizedName(name) != null;
    }

    pub fn getAttribute(self: *const List, name: String, element: ?*Element, frame: *Frame) !?*Attribute {
        const entry = (try self.getEntry(name, frame)) orelse return null;
        return try self.getOrCreateAttribute(entry, element, frame);
    }

    pub fn getAttributeNS(
        self: *const List,
        maybe_namespace: ?[]const u8,
        local_name: String,
        element: ?*Element,
        frame: *Frame,
    ) !?*Attribute {
        const entry = self.getEntryWithNamespaceAndLocal(maybe_namespace, local_name.str()) orelse return null;
        return try self.getOrCreateAttribute(entry, element, frame);
    }

    /// Memoized Attribute view for a list Entry (XPath attribute axis, NamedNodeMap).
    pub fn getOrCreateAttribute(self: *const List, entry: *const Entry, element: ?*Element, frame: *Frame) !*Attribute {
        _ = self;
        const gop = try frame._attribute_lookup.getOrPut(frame.arena, @intFromPtr(entry));
        if (gop.found_existing) {
            return gop.value_ptr.*;
        }
        const attribute = try entry.toAttribute(element, frame);
        gop.value_ptr.* = attribute;
        return attribute;
    }

    pub fn put(self: *List, name: String, value: String, element: *Element, frame: *Frame) !*Entry {
        const result = try self.getEntryAndNormalizedName(name, frame);
        return self._put(result, value, element, frame, null);
    }

    pub fn putSafe(self: *List, name: String, value: String, element: *Element, frame: *Frame) !*Entry {
        const entry = self.getEntryWithNormalizedName(name);
        return self._put(.{ .entry = entry, .normalized = name }, value, element, frame, null);
    }

    pub fn putNS(
        self: *List,
        maybe_namespace: ?[]const u8,
        qualified_name: String,
        value: String,
        element: *Element,
        frame: *Frame,
    ) !*Entry {
        const namespace = if (maybe_namespace) |uri|
            if (uri.len > 0) try String.init(frame.arena, uri, .{}) else null
        else
            null;
        const entry = self.getEntryWithNamespaceAndLocal(maybe_namespace, localNameSlice(qualified_name.str()));
        return self._put(
            .{ .entry = entry, .normalized = qualified_name },
            value,
            element,
            frame,
            namespace,
        );
    }

    fn _put(
        self: *List,
        result: NormalizeAndEntry,
        value: String,
        element: *Element,
        frame: *Frame,
        namespace_value: ?String,
    ) !*Entry {
        const is_id = namespace_value == null and shouldAddToIdMap(result.normalized, element);

        var entry: *Entry = undefined;
        var old_value: ?String = null;
        // Writing the value an attribute already has is still observable to
        // mutation observers, but leaves the document as it was.
        var unchanged = false;
        if (result.entry) |e| {
            old_value = try e._value.dupe(frame.call_arena);
            unchanged = namespace_value == null and e._namespace == null and e._value.eql(value);
            if (is_id) {
                frame.removeElementId(element, e._value.str());
            }
            e._value = try value.dupe(frame.arena);
            e._name = try result.normalized.dupe(frame.arena);
            e._namespace = namespace_value;
            dom_stamp.bump();
            if (frame._attribute_lookup.get(@intFromPtr(e))) |attribute| {
                attribute._name = e._name;
                attribute._namespace = e._namespace;
                attribute._value = e._value;
            }
            entry = e;
        } else {
            entry = try frame._factory.create(Entry{
                ._node = .{},
                ._name = try result.normalized.dupe(frame.arena),
                ._value = try value.dupe(frame.arena),
                ._namespace = namespace_value,
            });
            self._list.append(&entry._node);
            dom_stamp.bump();
            self._len += 1;
        }

        if (is_id) {
            const parent = element.asNode()._parent orelse {
                return entry;
            };
            try frame.addElementId(parent, element, entry._value.str());
        }
        if (!unchanged) frame.domChanged();
        frame.attributeChange(
            element,
            result.normalized,
            entry._value,
            old_value,
            if (entry._namespace) |namespace| namespace.str() else null,
        );
        if (element.is(Element.Html.IFrame)) |iframe| try iframe.navigationAttributeChanged(result.normalized.str(), frame);
        return entry;
    }

    // Optimized for cloning. We know `name` is already normalized. We know there isn't duplicates.
    // We know the Element is detached (and thus, don't need to check for `id`).
    pub fn putForCloned(self: *List, name: []const u8, value: []const u8, frame: *Frame) !void {
        const entry = try frame._factory.create(Entry{
            ._node = .{},
            ._name = try String.init(frame.arena, name, .{}),
            ._value = try String.init(frame.arena, value, .{}),
            ._namespace = null,
        });
        self._list.append(&entry._node);
        dom_stamp.bump();
        self._len += 1;
    }

    // not efficient, won't be called often (if ever!)
    pub fn putAttribute(self: *List, attribute: *Attribute, element: *Element, frame: *Frame) !?*Attribute {
        // we expect our caller to make sure this is true
        if (comptime IS_DEBUG) {
            std.debug.assert(attribute._element == null);
        }

        const existing_attribute = if (attribute._namespace) |namespace|
            try self.getAttributeNS(namespace.str(), .wrap(localNameSlice(attribute._name.str())), element, frame)
        else
            try self.getAttribute(attribute._name, element, frame);

        const entry = if (attribute._namespace) |namespace|
            try self.putNS(namespace.str(), attribute._name, attribute._value, element, frame)
        else
            try self.put(attribute._name, attribute._value, element, frame);
        attribute._element = element;
        try frame._attribute_lookup.put(frame.arena, @intFromPtr(entry), attribute);
        return existing_attribute;
    }

    // called form our parser, names already lower-cased
    pub fn putNew(self: *List, name: []const u8, value: []const u8, frame: *Frame) !void {
        if (try self.getEntry(.wrap(name), frame) != null) {
            // When parsing, if there are duplicate names, it isn't valid, and
            // the first is kept
            return;
        }

        const entry = try frame._factory.create(Entry{
            ._node = .{},
            ._name = try String.init(frame.arena, name, .{}),
            ._value = try String.init(frame.arena, value, .{}),
            ._namespace = null,
        });
        self._list.append(&entry._node);
        dom_stamp.bump();
        self._len += 1;
    }

    pub fn delete(self: *List, name: String, element: *Element, frame: *Frame) !void {
        const result = try self.getEntryAndNormalizedName(name, frame);
        const entry = result.entry orelse return;
        return self.deleteEntry(entry, result.normalized, element, frame);
    }

    pub fn deleteNS(
        self: *List,
        maybe_namespace: ?[]const u8,
        local_name: String,
        element: *Element,
        frame: *Frame,
    ) !void {
        const entry = self.getEntryWithNamespaceAndLocal(maybe_namespace, local_name.str()) orelse return;
        return self.deleteEntry(entry, entry._name, element, frame);
    }

    fn deleteEntry(self: *List, entry: *Entry, normalized_name: String, element: *Element, frame: *Frame) !void {
        const is_id = entry._namespace == null and shouldAddToIdMap(normalized_name, element);
        const old_value = entry._value;

        if (is_id) {
            frame.removeElementId(element, entry._value.str());
        }

        frame.domChanged();
        frame.attributeRemove(
            element,
            normalized_name,
            old_value,
            if (entry._namespace) |namespace| namespace.str() else null,
        );
        _ = frame._attribute_lookup.remove(@intFromPtr(entry));
        self._list.remove(&entry._node);
        dom_stamp.bump();
        self._len -= 1;
        frame._factory.destroy(entry);
        if (element.is(Element.Html.IFrame)) |iframe| try iframe.navigationAttributeChanged(normalized_name.str(), frame);
    }

    pub fn getNames(self: *const List, frame: *Frame) ![][]const u8 {
        var arr: std.ArrayList([]const u8) = .empty;
        var node = self._list.first;
        while (node) |n| {
            try arr.append(frame.call_arena, Entry.fromNode(n)._name.str());
            node = n.next;
        }
        return arr.items;
    }

    pub fn iterator(self: *List) InnerIterator {
        return .{ ._node = self._list.first };
    }

    fn getEntry(self: *const List, name: String, frame: *Frame) !?*Entry {
        const result = try self.getEntryAndNormalizedName(name, frame);
        return result.entry;
    }

    // Dangerous, the returned normalized name is only valid until someone
    // else uses pages.buf.
    const NormalizeAndEntry = struct {
        entry: ?*Entry,
        normalized: String,
    };
    fn getEntryAndNormalizedName(self: *const List, name: String, frame: *Frame) !NormalizeAndEntry {
        const normalized =
            if (self.normalize) try normalizeNameForLookup(name, frame) else name;

        return .{
            .normalized = normalized,
            .entry = self.getEntryWithNormalizedName(normalized),
        };
    }

    fn getEntryWithNormalizedName(self: *const List, name: String) ?*Entry {
        var node = self._list.first;
        while (node) |n| {
            var e = Entry.fromNode(n);
            if (e._name.eql(name)) {
                return e;
            }
            node = n.next;
        }
        return null;
    }

    fn getEntryWithNamespaceAndLocal(self: *const List, maybe_namespace: ?[]const u8, local_name: []const u8) ?*Entry {
        var node = self._list.first;
        while (node) |n| {
            const entry = Entry.fromNode(n);
            if (namespaceEquals(entry._namespace, maybe_namespace) and
                std.mem.eql(u8, localNameSlice(entry._name.str()), local_name))
            {
                return entry;
            }
            node = n.next;
        }
        return null;
    }

    pub const Entry = struct {
        _name: String,
        _value: String,
        _namespace: ?String,
        _node: std.DoublyLinkedList.Node,

        fn fromNode(n: *std.DoublyLinkedList.Node) *Entry {
            return @alignCast(@fieldParentPtr("_node", n));
        }

        /// Returns true if 2 entries are equal.
        /// This doesn't compare `_node` fields.
        pub fn eql(self: *const Entry, other: *const Entry) bool {
            return self._name.eql(other._name) and self._value.eql(other._value);
        }

        pub fn format(self: *const Entry, writer: *std.Io.Writer) !void {
            return formatAttribute(self._name, self._value, writer);
        }

        pub fn toAttribute(self: *const Entry, element: ?*Element, frame: *Frame) !*Attribute {
            return frame._factory.node(Attribute{
                ._proto = undefined,
                ._element = element,
                // Cannot directly reference self._name.str() and self._value.str()
                // This attribute can outlive the list entry (the node can be
                // removed from the element's attribute, but still exist in the DOM)
                ._name = try self._name.dupe(frame.arena),
                ._value = try self._value.dupe(frame.arena),
                ._namespace = if (self._namespace) |namespace| try namespace.dupe(frame.arena) else null,
            });
        }
    };
};

fn shouldAddToIdMap(normalized_name: String, element: *Element) bool {
    if (!normalized_name.eql(comptime .wrap("id"))) {
        return false;
    }

    const node = element.asNode();
    // Shadow tree elements are always added to their shadow root's map
    if (node.isInShadowTree()) {
        return true;
    }
    // Document tree elements only when connected
    return node.isConnected();
}

pub fn validateAttributeName(name: String) !void {
    const name_str = name.str();

    if (name_str.len == 0) {
        return error.InvalidCharacterError;
    }

    const first = name_str[0];
    if ((first >= '0' and first <= '9') or first == '-' or first == '.') {
        return error.InvalidCharacterError;
    }

    for (name_str) |c| {
        if (c == 0 or c == '/' or c == '=' or c == '>' or std.ascii.isWhitespace(c)) {
            return error.InvalidCharacterError;
        }

        const is_valid = (c >= 'a' and c <= 'z') or
            (c >= 'A' and c <= 'Z') or
            (c >= '0' and c <= '9') or
            c == '_' or c == '-' or c == '.' or c == ':';

        if (!is_valid) {
            return error.InvalidCharacterError;
        }
    }
}

fn normalizeNameForLookup(name: String, frame: *Frame) !String {
    if (!needsLowerCasing(name.str())) {
        return name;
    }
    const normalized = if (name.len < frame.buf.len)
        std.ascii.lowerString(&frame.buf, name.str())
    else
        try std.ascii.allocLowerString(frame.call_arena, name.str());

    return .wrap(normalized);
}

pub fn normalizeNameForLookupAlloc(allocator: Allocator, name: String) !String {
    if (!needsLowerCasing(name.str())) {
        return name.dupe(allocator);
    }
    const normalized = try std.ascii.allocLowerString(allocator, name.str());
    return .wrap(normalized);
}

fn needsLowerCasing(name: []const u8) bool {
    var remaining = name;
    if (comptime std.simd.suggestVectorLength(u8)) |vector_len| {
        while (remaining.len > vector_len) {
            const chunk: @Vector(vector_len, u8) = remaining[0..vector_len].*;
            if (@reduce(.Min, chunk) <= 'Z') {
                return true;
            }
            remaining = remaining[vector_len..];
        }
    }

    for (remaining) |b| {
        if (std.ascii.isUpper(b)) {
            return true;
        }
    }
    return false;
}

pub const NamedNodeMap = struct {
    _list: *List,

    // Whenever the NamedNodeMap creates an Attribute, it needs to provide the
    // "ownerElement".
    _element: *Element,

    pub fn length(self: *const NamedNodeMap) u32 {
        return @intCast(self._list._list.len());
    }

    pub fn getAtIndex(self: *const NamedNodeMap, index: usize, frame: *Frame) !?*Attribute {
        var i: usize = 0;
        var node = self._list._list.first;
        while (node) |n| {
            if (i == index) {
                var entry = List.Entry.fromNode(n);
                const gop = try frame._attribute_lookup.getOrPut(frame.arena, @intFromPtr(entry));
                if (gop.found_existing) {
                    return gop.value_ptr.*;
                }
                const attribute = try entry.toAttribute(self._element, frame);
                gop.value_ptr.* = attribute;
                return attribute;
            }
            node = n.next;
            i += 1;
        }
        return null;
    }

    pub fn getByName(self: *const NamedNodeMap, name: String, frame: *Frame) !?*Attribute {
        return self._list.getAttribute(name, self._element, frame);
    }

    pub fn set(self: *const NamedNodeMap, attribute: *Attribute, frame: *Frame) !?*Attribute {
        attribute._element = null; // just a requirement of list.putAttribute, it'll re-set it.
        return self._list.putAttribute(attribute, self._element, frame);
    }

    pub fn removeByName(self: *const NamedNodeMap, name: String, frame: *Frame) !?*Attribute {
        // this 2-step process (get then delete) isn't efficient. But we don't
        // expect this to be called often, and this lets us keep delete straightforward.
        const attr = (try self.getByName(name, frame)) orelse return null;
        try self._list.delete(name, self._element, frame);
        return attr;
    }

    const NamedNodeMapInnerIterator = struct {
        index: usize = 0,
        list: *const NamedNodeMap,

        const Entry = struct { usize, *Attribute };

        pub fn next(self: *@This(), frame: *Frame) !?Entry {
            const index = self.index;
            const attribute = try self.list.getAtIndex(index, frame) orelse return null;
            self.index = index + 1;
            return .{ index, attribute };
        }
    };

    pub const Iterator = GenericIterator(NamedNodeMapInnerIterator, "1");
    pub const KeyIterator = GenericIterator(NamedNodeMapInnerIterator, "0");
    pub const ValueIterator = Iterator;
    pub const EntryIterator = GenericIterator(NamedNodeMapInnerIterator, null);

    pub const JsApi = struct {
        pub const bridge = js.Bridge(NamedNodeMap);

        pub const Meta = struct {
            pub const name = "NamedNodeMap";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const length = bridge.accessor(NamedNodeMap.length, null, .{});
        pub const @"[int]" = bridge.indexed(NamedNodeMap.getAtIndex, null, .{ .null_as_undefined = true });
        pub const @"[str]" = bridge.namedIndexed(NamedNodeMap.getByName, null, null, null, .{ .null_as_undefined = true });
        pub const getNamedItem = bridge.function(NamedNodeMap.getByName, .{});
        pub const getNamedItemNS = bridge.function(NamedNodeMap.getByNameNS, .{ .length = 2 });
        pub const setNamedItem = bridge.function(NamedNodeMap.set, .{});
        pub const setNamedItemNS = bridge.function(NamedNodeMap.setNS, .{ .length = 1 });
        pub const removeNamedItem = bridge.function(NamedNodeMap.removeByName, .{});
        pub const removeNamedItemNS = bridge.function(NamedNodeMap.removeByNameNS, .{ .length = 2 });
        pub const item = bridge.function(_item, .{});
        pub const keys = bridge.function(NamedNodeMap.keys, .{});
        pub const values = bridge.function(NamedNodeMap.values, .{});
        pub const entries = bridge.function(NamedNodeMap.entries, .{});
        pub const forEach = bridge.function(NamedNodeMap.forEach, .{});
        fn _item(self: *const NamedNodeMap, index: i32, frame: *Frame) !?*Attribute {
            // the bridge.indexed handles this, so if we want
            //   list.item(-2) to return the same as list[-2] we need to
            // 1 - take an i32 for the index
            // 2 - return null if it's < 0
            if (index < 0) {
                return null;
            }
            return self.getAtIndex(@intCast(index), frame);
        }
        pub const symbol_iterator = bridge.iterator(NamedNodeMap.iterator, .{});
    };

    fn innerIterator(self: *const NamedNodeMap) NamedNodeMapInnerIterator {
        return .{ .list = self };
    }

    pub fn iterator(self: *const NamedNodeMap, frame: *Frame) !*Iterator {
        return .init(self.innerIterator(), frame);
    }

    pub fn keys(self: *const NamedNodeMap, frame: *Frame) !*KeyIterator {
        return .init(self.innerIterator(), frame);
    }

    pub fn values(self: *const NamedNodeMap, frame: *Frame) !*ValueIterator {
        return .init(self.innerIterator(), frame);
    }

    pub fn entries(self: *const NamedNodeMap, frame: *Frame) !*EntryIterator {
        return .init(self.innerIterator(), frame);
    }

    pub fn forEach(self: *NamedNodeMap, cb: js.Function, this_arg: ?js.Value, frame: *Frame) !void {
        const receiver = this_arg orelse js.Value{ .local = cb.local, .handle = cb.local.isolate.initUndefined() };
        const len = self.length();
        for (0..len) |i| {
            const attribute = try self.getAtIndex(i, frame) orelse continue;
            try cb.callWithThisRethrow(void, receiver, .{ attribute, i, self });
        }
    }

    pub fn getByNameNS(self: *const NamedNodeMap, maybe_namespace: ?[]const u8, local_name: []const u8, frame: *Frame) !?*Attribute {
        return self._list.getAttributeNS(maybe_namespace, .wrap(local_name), self._element, frame);
    }

    pub fn setNS(self: *const NamedNodeMap, attribute: *Attribute, frame: *Frame) !?*Attribute {
        return self.set(attribute, frame);
    }

    pub fn removeByNameNS(self: *const NamedNodeMap, maybe_namespace: ?[]const u8, local_name: []const u8, frame: *Frame) !?*Attribute {
        const attr = (try self.getByNameNS(maybe_namespace, local_name, frame)) orelse return null;
        try self._list.deleteNS(maybe_namespace, .wrap(local_name), self._element, frame);
        return attr;
    }
};

fn localNameSlice(name: []const u8) []const u8 {
    const colon = std.mem.lastIndexOfScalar(u8, name, ':') orelse return name;
    return name[colon + 1 ..];
}

fn namespaceEquals(namespace: ?String, maybe_namespace: ?[]const u8) bool {
    const uri = maybe_namespace orelse return namespace == null;
    if (uri.len == 0) return namespace == null;
    return if (namespace) |value| std.mem.eql(u8, value.str(), uri) else false;
}

// Not meant to be exposed. The "public" iterator is a NamedNodeMap, and it's a
// bit awkward. Having this for more straightforward key=>value is useful for
// the few internal places we need to iterate through the attributes (e.g. dump)
pub const InnerIterator = struct {
    _node: ?*std.DoublyLinkedList.Node = null,

    pub fn next(self: *InnerIterator) ?*List.Entry {
        const node = self._node orelse return null;
        self._node = node.next;
        return List.Entry.fromNode(node);
    }
};

fn formatAttribute(name: String, value_: String, writer: *std.Io.Writer) !void {
    try writer.writeAll(name.str());

    // Boolean attributes with empty values are serialized without a value

    const value = value_.str();
    if (value.len == 0 and boolean_attributes_lookup.has(name.str())) {
        return;
    }

    try writer.writeByte('=');
    if (value.len == 0) {
        return writer.writeAll("\"\"");
    }

    try writer.writeByte('"');
    const offset = std.mem.indexOfAny(u8, value, "`' &\"<>=") orelse {
        try writer.writeAll(value);
        return writer.writeByte('"');
    };

    try writeEscapedAttributeValue(value, offset, writer);
    return writer.writeByte('"');
}

const boolean_attributes = [_][]const u8{
    "checked",
    "disabled",
    "required",
    "readonly",
    "multiple",
    "selected",
    "autofocus",
    "autoplay",
    "controls",
    "loop",
    "muted",
    "hidden",
    "async",
    "defer",
    "novalidate",
    "formnovalidate",
    "ismap",
    "reversed",
    "default",
    "open",
};

const boolean_attributes_lookup = std.StaticStringMap(void).initComptime(blk: {
    var entries: [boolean_attributes.len]struct { []const u8, void } = undefined;
    for (boolean_attributes, 0..) |attr, i| {
        entries[i] = .{ attr, {} };
    }
    break :blk entries;
});

fn writeEscapedAttributeValue(value: []const u8, first_offset: usize, writer: *std.Io.Writer) !void {
    // Write everything before the first special character
    try writer.writeAll(value[0..first_offset]);
    try writer.writeAll(switch (value[first_offset]) {
        '&' => "&amp;",
        '"' => "&quot;",
        '<' => "&lt;",
        '>' => "&gt;",
        '=' => "=",
        ' ' => " ",
        '`' => "`",
        '\'' => "'",
        else => unreachable,
    });

    var remaining = value[first_offset + 1 ..];
    while (std.mem.indexOfAny(u8, remaining, "&\"<>")) |offset| {
        try writer.writeAll(remaining[0..offset]);
        try writer.writeAll(switch (remaining[offset]) {
            '&' => "&amp;",
            '"' => "&quot;",
            '<' => "&lt;",
            '>' => "&gt;",
            else => unreachable,
        });
        remaining = remaining[offset + 1 ..];
    }

    if (remaining.len > 0) {
        try writer.writeAll(remaining);
    }
}

const testing = @import("../../../../testing/testing.zig");
test "WebApi: NamedNodeMap collection methods" {
    try testing.htmlRunner("regression/namednodemap_collection_methods.html", .{});
}

test "WebApi: namespace-aware attributes" {
    try testing.htmlRunner("regression/namespace_attributes.html", .{});
}
