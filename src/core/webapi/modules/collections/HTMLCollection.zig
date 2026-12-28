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

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const TreeWalker = @import("../dom/TreeWalker.zig");
const NodeLive = @import("node_live.zig").NodeLive;
const Execution = js.Execution;

const Mode = enum {
    tag,
    tag_name,
    tag_name_ns,
    class_name,
    all_elements,
    child_elements,
    child_tag,
    selected_options,
    links,
    anchors,
    form,
    table_rows,
    table_cells,
    empty,
};

const HTMLCollection = @This();

_data: union(Mode) {
    tag: NodeLive(.tag),
    tag_name: NodeLive(.tag_name),
    tag_name_ns: NodeLive(.tag_name_ns),
    class_name: NodeLive(.class_name),
    all_elements: NodeLive(.all_elements),
    child_elements: NodeLive(.child_elements),
    child_tag: NodeLive(.child_tag),
    selected_options: NodeLive(.selected_options),
    links: NodeLive(.links),
    anchors: NodeLive(.anchors),
    form: NodeLive(.form),
    table_rows: NodeLive(.table_rows),
    table_cells: NodeLive(.table_cells),
    empty: void,
},

pub fn length(self: *HTMLCollection, frame: *const Frame) u32 {
    return switch (self._data) {
        .empty => 0,
        inline else => |*impl| impl.length(frame),
    };
}

pub fn getAtIndex(self: *HTMLCollection, index: usize, frame: *const Frame) ?*Element {
    return switch (self._data) {
        .empty => null,
        inline else => |*impl| impl.getAtIndex(index, frame),
    };
}

fn indexedGet(self: *HTMLCollection, index: u32, frame: *Frame) ?*Element {
    return self.getAtIndex(index, frame);
}

fn indexedSet(self: *HTMLCollection, index: u32, _: js.Value, frame: *Frame) bool {
    _ = self;
    _ = index;
    _ = frame;
    return false;
}

fn indexedDelete(self: *HTMLCollection, index: u32, frame: *Frame) error{NotHandled}!bool {
    if (self.getAtIndex(index, frame) != null) {
        return false;
    }
    return error.NotHandled;
}

fn namedSet(self: *HTMLCollection, name: []const u8, _: js.Value, frame: *Frame) error{NotHandled}!bool {
    if (name.len == 0) return error.NotHandled;
    if (self.getByName(name, frame) != null) {
        return false;
    }
    return error.NotHandled;
}

fn namedDelete(self: *HTMLCollection, name: []const u8, frame: *Frame) error{NotHandled}!bool {
    if (name.len == 0) return error.NotHandled;
    if (self.getByName(name, frame) != null) {
        return false;
    }
    return error.NotHandled;
}

fn getIndexes(self: *HTMLCollection, frame: *Frame) !js.Array {
    const len = self.length(frame);
    var arr = frame.js.local.?.newArray(len);
    for (0..len) |i| {
        _ = try arr.set(@intCast(i), i, .{});
    }
    return arr;
}

pub fn getByName(self: *HTMLCollection, name: []const u8, frame: *Frame) ?*Element {
    if (name.len == 0) {
        return null;
    }

    return switch (self._data) {
        .empty => null,
        inline else => |*impl| impl.getByName(name, frame),
    };
}

pub fn iterator(self: *HTMLCollection, exec: *const Execution) !*Iterator {
    return Iterator.init(.{
        .list = self,
        .tw = switch (self._data) {
            .tag => |*impl| .{ .tag = impl._tw.clone() },
            .tag_name => |*impl| .{ .tag_name = impl._tw.clone() },
            .tag_name_ns => |*impl| .{ .tag_name_ns = impl._tw.clone() },
            .class_name => |*impl| .{ .class_name = impl._tw.clone() },
            .all_elements => |*impl| .{ .all_elements = impl._tw.clone() },
            .child_elements => |*impl| .{ .child_elements = impl._tw.clone() },
            .child_tag => |*impl| .{ .child_tag = impl._tw.clone() },
            .selected_options => |*impl| .{ .selected_options = impl._tw.clone() },
            .links => |*impl| .{ .links = impl._tw.clone() },
            .anchors => |*impl| .{ .anchors = impl._tw.clone() },
            .form => |*impl| .{ .form = impl._tw.clone() },
            .table_rows => |*impl| .{ .table_rows = impl._tw.clone() },
            .table_cells => |*impl| .{ .table_cells = impl._tw.clone() },
            .empty => .empty,
        },
    }, exec);
}

const GenericIterator = @import("iterator.zig").Entry;
pub const Iterator = GenericIterator(struct {
    list: *HTMLCollection,
    tw: union(Mode) {
        tag: TreeWalker.FullExcludeSelf,
        tag_name: TreeWalker.FullExcludeSelf,
        tag_name_ns: TreeWalker.FullExcludeSelf,
        class_name: TreeWalker.FullExcludeSelf,
        all_elements: TreeWalker.FullExcludeSelf,
        child_elements: TreeWalker.Children,
        child_tag: TreeWalker.Children,
        selected_options: TreeWalker.Children,
        links: TreeWalker.FullExcludeSelf,
        anchors: TreeWalker.FullExcludeSelf,
        form: TreeWalker.FullExcludeSelf,
        table_rows: @import("../element/html/Table.zig").RowWalker,
        table_cells: TreeWalker.Children,
        empty: void,
    },

    pub fn next(self: *@This(), _: *const Execution) ?*Element {
        return switch (self.list._data) {
            .tag => |*impl| impl.nextTw(&self.tw.tag),
            .tag_name => |*impl| impl.nextTw(&self.tw.tag_name),
            .tag_name_ns => |*impl| impl.nextTw(&self.tw.tag_name_ns),
            .class_name => |*impl| impl.nextTw(&self.tw.class_name),
            .all_elements => |*impl| impl.nextTw(&self.tw.all_elements),
            .child_elements => |*impl| impl.nextTw(&self.tw.child_elements),
            .child_tag => |*impl| impl.nextTw(&self.tw.child_tag),
            .selected_options => |*impl| impl.nextTw(&self.tw.selected_options),
            .links => |*impl| impl.nextTw(&self.tw.links),
            .anchors => |*impl| impl.nextTw(&self.tw.anchors),
            .form => |*impl| impl.nextTw(&self.tw.form),
            .table_rows => |*impl| impl.nextTw(&self.tw.table_rows),
            .table_cells => |*impl| impl.nextTw(&self.tw.table_cells),
            .empty => return null,
        };
    }
}, null);

pub const JsApi = struct {
    pub const bridge = js.Bridge(HTMLCollection);

    pub const Meta = struct {
        pub const name = "HTMLCollection";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const length = bridge.accessor(HTMLCollection.length, null, .{});
    pub const @"[int]" = bridge.indexedWithSetterDeleter(
        HTMLCollection.indexedGet,
        HTMLCollection.getIndexes,
        HTMLCollection.indexedSet,
        HTMLCollection.indexedDelete,
        .{ .null_as_undefined = true, .enumerable = true, .legacy_platform_receiver = true },
    );
    pub const @"[str]" = bridge.namedIndexed(struct {
        // The bridge interprets a null return value (with `null_as_undefined`)
        // as "intercepted with undefined", which makes `name in collection`
        // evaluate to true even when no element matches. Per the HTML spec
        // we must signal "not handled" to V8 via `error.NotHandled` so the
        // `in` operator and property enumeration behave correctly.
        pub fn wrap(self: *HTMLCollection, name: []const u8, frame: *Frame) !*Element {
            if (name.len == 0) return error.NotHandled;
            return self.getByName(name, frame) orelse return error.NotHandled;
        }
    }.wrap, HTMLCollection.namedSet, HTMLCollection.namedDelete, null, .{ .null_as_undefined = true, .legacy_platform_receiver = true });

    pub const item = bridge.function(_item, .{});
    fn _item(self: *HTMLCollection, index: u32, frame: *Frame) ?*Element {
        return self.getAtIndex(index, frame);
    }

    pub const namedItem = bridge.function(HTMLCollection.getByName, .{});
    pub const symbol_iterator = bridge.iterator(HTMLCollection.iterator, .{});
};
