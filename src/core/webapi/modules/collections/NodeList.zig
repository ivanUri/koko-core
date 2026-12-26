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
const RC = @import("../../../../support/rc.zig").RC;

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");

const Node = @import("../dom/Node.zig");

const ChildNodes = @import("ChildNodes.zig");
const RadioNodeList = @import("RadioNodeList.zig");
const SelectorList = @import("../selector/List.zig");
const NodeLive = @import("node_live.zig").NodeLive;

const NodeList = @This();

_data: union(enum) {
    child_nodes: *ChildNodes,
    selector_list: *SelectorList,
    radio_node_list: *RadioNodeList,
    name: NodeLive(.name),
},
_rc: RC(u32) = .{},

pub fn deinit(self: *NodeList, page: *Page) void {
    switch (self._data) {
        .child_nodes => |cn| cn.deinit(page),
        .selector_list => |list| list.deinit(page),
        else => {},
    }
}

pub fn releaseRef(self: *NodeList, page: *Page) void {
    self._rc.release(self, page);
}

pub fn acquireRef(self: *NodeList) void {
    self._rc.acquire();
}

pub fn isLive(self: *const NodeList) bool {
    return self._rc.count > 0;
}

pub fn length(self: *NodeList, frame: *Frame) !u32 {
    return switch (self._data) {
        .child_nodes => |impl| impl.length(frame),
        .selector_list => |impl| @intCast(impl.getLength()),
        .radio_node_list => |impl| impl.getLength(),
        .name => |*impl| impl.length(frame),
    };
}

pub fn indexedGet(self: *NodeList, index: usize, frame: *Frame) !*Node {
    return try self.getAtIndex(index, frame) orelse return error.NotHandled;
}

pub fn getAtIndex(self: *NodeList, index: usize, frame: *Frame) !?*Node {
    return switch (self._data) {
        .child_nodes => |impl| impl.getAtIndex(index, frame),
        .selector_list => |impl| impl.getAtIndex(index),
        .radio_node_list => |impl| impl.getAtIndex(index, frame),
        .name => |*impl| if (impl.getAtIndex(index, frame)) |el| el.asNode() else null,
    };
}

pub fn keys(self: *NodeList, frame: *Frame) !*KeyIterator {
    return .init(.{ .list = self }, frame);
}

pub fn values(self: *NodeList, frame: *Frame) !*ValueIterator {
    return .init(.{ .list = self }, frame);
}

pub fn entries(self: *NodeList, frame: *Frame) !*EntryIterator {
    return .init(.{ .list = self }, frame);
}

pub fn forEach(self: *NodeList, cb: js.Function, this_arg: ?js.Value, frame: *Frame) !void {
    // Value iterable forEach follows Array.prototype.forEach: capture the
    // initial length, skip disappeared indices, and propagate callback errors.
    const local = cb.local;
    const receiver = this_arg orelse js.Value{ .local = local, .handle = local.isolate.initUndefined() };
    const len = try self.length(frame);
    for (0..len) |i| {
        const node = try self.getAtIndex(i, frame) orelse continue;
        try cb.callWithThisRethrow(void, receiver, .{ node, i, self });
    }
}

const GenericIterator = @import("iterator.zig").Entry;
pub const KeyIterator = GenericIterator(Iterator, "0");
pub const ValueIterator = GenericIterator(Iterator, "1");
pub const EntryIterator = GenericIterator(Iterator, null);

const Iterator = struct {
    index: u32 = 0,
    list: *NodeList,

    const Entry = struct { u32, *Node };

    pub fn deinit(self: *Iterator, page: *Page) void {
        self.list.releaseRef(page);
    }

    pub fn releaseRef(self: *Iterator, page: *Page) void {
        self.list.releaseRef(page);
    }

    pub fn acquireRef(self: *Iterator) void {
        self.list.acquireRef();
    }

    pub fn isLive(self: *const Iterator) bool {
        return self.list.isLive();
    }

    pub fn next(self: *Iterator, frame: *Frame) !?Entry {
        const index = self.index;
        const node = try self.list.getAtIndex(index, frame) orelse return null;
        self.index = index + 1;
        return .{ index, node };
    }
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(NodeList);

    pub const Meta = struct {
        pub const name = "NodeList";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const length = bridge.accessor(NodeList.length, null, .{});
    pub const @"[]" = bridge.indexed(NodeList.indexedGet, getIndexes, .{ .null_as_undefined = true });
    pub const item = bridge.function(NodeList.getAtIndex, .{});
    pub const keys = bridge.function(NodeList.keys, .{});
    pub const values = bridge.function(NodeList.values, .{});
    pub const entries = bridge.function(NodeList.entries, .{});
    pub const forEach = bridge.function(NodeList.forEach, .{});
    pub const symbol_iterator = bridge.iterator(NodeList.values, .{});

    fn getIndexes(self: *NodeList, frame: *Frame) !js.Array {
        const len = try self.length(frame);
        var arr = frame.js.local.?.newArray(len);
        for (0..len) |i| {
            _ = try arr.set(@intCast(i), i, .{});
        }
        return arr;
    }
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: NodeList forEach callback semantics" {
    try testing.htmlRunner("regression/nodelist_foreach_semantics.html", .{});
}
