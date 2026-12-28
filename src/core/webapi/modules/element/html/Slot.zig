const std = @import("std");
const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");
const ShadowRoot = @import("../../dom/ShadowRoot.zig");

const Slot = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Slot) *Element {
    return self._proto._proto;
}

pub fn asConstElement(self: *const Slot) *const Element {
    return self._proto._proto;
}

pub fn asNode(self: *Slot) *Node {
    return self.asElement().asNode();
}

pub fn getName(self: *const Slot) []const u8 {
    return self.asConstElement().getAttributeSafe(comptime .wrap("name")) orelse "";
}

pub fn setName(self: *Slot, name: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("name"), .wrap(name), frame);
}

const AssignedNodesOptions = struct {
    flatten: bool = false,
};

pub fn assignedNodes(self: *Slot, opts_: ?AssignedNodesOptions, frame: *Frame) ![]const *Node {
    const opts = opts_ orelse AssignedNodesOptions{};
    var nodes: std.ArrayList(*Node) = .empty;
    try self.collectAssignedNodes(false, &nodes, opts, frame);
    return nodes.items;
}

pub fn assignedElements(self: *Slot, opts_: ?AssignedNodesOptions, frame: *Frame) ![]const *Element {
    const opts = opts_ orelse AssignedNodesOptions{};
    var elements: std.ArrayList(*Element) = .empty;
    try self.collectAssignedNodes(true, &elements, opts, frame);
    return elements.items;
}

fn CollectionType(comptime elements: bool) type {
    return if (elements) *std.ArrayList(*Element) else *std.ArrayList(*Node);
}

fn collectAssignedNodes(self: *Slot, comptime elements: bool, coll: CollectionType(elements), opts: AssignedNodesOptions, frame: *Frame) !void {
    const allocator = frame.call_arena;
    const shadow_root = self.findShadowRoot() orelse return;

    if (shadow_root.usesManualSlotAssignment()) {
        if (frame.getManualSlotAssignment(self)) |manual| {
            for (manual) |child| {
                if (opts.flatten) {
                    if (child.is(Slot)) |child_slot| {
                        if (child_slot.findShadowRoot()) |_| {
                            try child_slot.collectAssignedNodes(elements, coll, opts, frame);
                            continue;
                        }
                    }
                }
                if (comptime elements) {
                    if (child.is(Element)) |el| {
                        try coll.append(allocator, el);
                    }
                } else {
                    try coll.append(allocator, child);
                }
            }
            return;
        }
    }

    const slot_name = self.getName();

    const host = shadow_root.getHost();
    const initial_count = coll.items.len;
    var it = host.asNode().childrenIterator();
    while (it.next()) |child| {
        if (!isAssignedToSlot(child, slot_name)) {
            continue;
        }

        if (opts.flatten) {
            if (child.is(Slot)) |child_slot| {
                // Only flatten if the child slot is actually in a shadow tree
                if (child_slot.findShadowRoot()) |_| {
                    try child_slot.collectAssignedNodes(elements, coll, opts, frame);
                    continue;
                }
                // Otherwise, treat it as a regular element and fall through
            }
        }

        if (comptime elements) {
            if (child.is(Element)) |el| {
                try coll.append(allocator, el);
            }
        } else {
            try coll.append(allocator, child);
        }
    }

    // If flatten is true and no assigned nodes were found, return fallback content
    if (opts.flatten and coll.items.len == initial_count) {
        var child_it = self.asNode().childrenIterator();
        while (child_it.next()) |child| {
            if (comptime elements) {
                if (child.is(Element)) |el| {
                    try coll.append(allocator, el);
                }
            } else {
                try coll.append(allocator, child);
            }
        }
    }
}

pub fn assign(self: *Slot, nodes: []const *Node, frame: *Frame) !void {
    const shadow_root = self.findShadowRoot() orelse return error.NotSupported;
    if (!shadow_root.usesManualSlotAssignment()) return error.NotSupported;

    var affected: std.AutoHashMapUnmanaged(*Slot, void) = .{};
    defer affected.deinit(frame.call_arena);

    try affected.put(frame.call_arena, self, {});

    if (frame.getManualSlotAssignment(self)) |old_nodes| {
        for (old_nodes) |n| {
            if (n.is(Element)) |el| {
                if (frame._element_assigned_slots.get(el)) |s| {
                    try affected.put(frame.call_arena, s, {});
                }
            }
        }
    }

    for (nodes) |n| {
        if (n.is(Element)) |el| {
            if (frame._element_assigned_slots.get(el)) |s| {
                try affected.put(frame.call_arena, s, {});
            }
        }
    }

    try frame.setManualSlotAssignment(self, nodes);

    var it = affected.keyIterator();
    while (it.next()) |slot_ptr| {
        frame.signalSlotChange(slot_ptr.*);
    }
}

fn findShadowRoot(self: *Slot) ?*ShadowRoot {
    // Walk up the parent chain to find the shadow root
    var parent = self.asNode()._parent;
    while (parent) |p| {
        if (p.is(ShadowRoot)) |shadow_root| {
            return shadow_root;
        }
        parent = p._parent;
    }
    return null;
}

fn isAssignedToSlot(node: *Node, slot_name: []const u8) bool {
    // Check if a node should be assigned to a slot with the given name
    if (node.is(Element)) |element| {
        // Get the slot attribute from the element
        const node_slot = element.getAttributeSafe(comptime .wrap("slot")) orelse "";

        // Match if:
        // - Both are empty (default slot)
        // - They match exactly
        return std.mem.eql(u8, node_slot, slot_name);
    }

    // Text nodes, comments, etc. are only assigned to the default slot
    // (when they have no preceding/following element siblings with slot attributes)
    // For simplicity, text nodes go to default slot if slot_name is empty
    return slot_name.len == 0;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Slot);

    pub const Meta = struct {
        pub const name = "HTMLSlotElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const name = bridge.accessor(Slot.getName, Slot.setName, .{});
    pub const assignedNodes = bridge.function(Slot.assignedNodes, .{});
    pub const assignedElements = bridge.function(Slot.assignedElements, .{});
    pub const assign = bridge.function(Slot.assign, .{ .length = 0 });
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTMLSlotElement" {
    try testing.htmlRunner("element/html/slot.html", .{});
}
