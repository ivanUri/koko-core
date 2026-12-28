// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.

const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");

/// The node as an HTML element of type `T`, or null.
pub fn as(node: *Node, comptime T: type) ?*T {
    const element = node.is(Element) orelse return null;
    return element.is(T);
}

/// Creates an element in the node document of `parent`.
pub fn create(parent: *Node, comptime T: type, comptime name: []const u8, frame: *Frame) !*T {
    const document = parent.ownerDocument(frame) orelse frame.document;
    const element = try document.createElement(name, null, frame);
    return element.is(T) orelse error.HierarchyError;
}

/// Position of `child` among the children of `parent` that are a `T`.
pub fn indexOf(parent: *Node, comptime T: type, child: *Node) i32 {
    var index: i32 = 0;
    var next = parent.firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        if (node == child) return index;
        if (as(node, T) != null) index += 1;
    }
    return -1;
}

/// insertRow() / insertCell(): -1 and the current count both append.
pub fn insert(parent: *Node, comptime T: type, comptime name: []const u8, index_: ?i32, frame: *Frame) !*T {
    const index = index_ orelse -1;
    if (index < -1) return error.IndexSizeError;

    var count: i32 = 0;
    var reference: ?*Node = null;
    var next = parent.firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        if (as(node, T) == null) continue;
        if (count == index) reference = node;
        count += 1;
    }
    if (index > count) return error.IndexSizeError;

    const child = try create(parent, T, name, frame);
    _ = try parent.insertBefore(child.asNode(), reference, frame);
    return child;
}

/// deleteRow() / deleteCell(): -1 removes the last one, if there is one.
pub fn delete(parent: *Node, comptime T: type, index: i32, frame: *Frame) !void {
    if (index < -1) return error.IndexSizeError;

    var count: i32 = 0;
    var found: ?*Node = null;
    var next = parent.firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        if (as(node, T) == null) continue;
        if (index == -1 or count == index) found = node;
        if (count == index) break;
        count += 1;
    }
    const child = found orelse {
        if (index == -1) return;
        return error.IndexSizeError;
    };
    _ = try parent.removeChild(child, frame);
}
