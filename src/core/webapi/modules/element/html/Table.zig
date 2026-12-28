const Reflection = @import("AttributeReflection.zig");
const js = @import("../../../../js/js.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");
const Frame = @import("../../../../browser/Frame.zig");
const collections = @import("../../collections/collections.zig");
const children = @import("table_children.zig");
const Caption = @import("TableCaption.zig");
const Column = @import("TableCol.zig");
const Section = @import("TableSection.zig");
const Row = @import("TableRow.zig");

const Table = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Table) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Table) *Node {
    return self.asElement().asNode();
}

const AttributeReflection = @import("AttributeReflection.zig");

// Sections, rows and cells: behaviour ported from Lightpanda
// (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.

fn firstChildOf(self: *Table, comptime T: type) ?*T {
    var next = self.asNode().firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        if (children.as(node, T)) |found| return found;
    }
    return null;
}

fn getCaption(self: *Table) ?*Caption {
    return self.firstChildOf(Caption);
}

fn setCaption(self: *Table, caption_: ?*Caption, frame: *Frame) !void {
    try self.deleteCaption(frame);
    const caption = caption_ orelse return;
    _ = try self.asNode().insertBefore(caption.asElement().asNode(), self.asNode().firstChild(), frame);
}

fn createCaption(self: *Table, frame: *Frame) !*Caption {
    if (self.getCaption()) |caption| return caption;
    const caption = try children.create(self.asNode(), Caption, "caption", frame);
    _ = try self.asNode().insertBefore(caption.asElement().asNode(), self.asNode().firstChild(), frame);
    return caption;
}

fn deleteCaption(self: *Table, frame: *Frame) !void {
    const caption = self.getCaption() orelse return;
    _ = try self.asNode().removeChild(caption.asElement().asNode(), frame);
}

fn findSection(self: *Table, tag: Element.Tag) ?*Section {
    var next = self.asNode().firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        const section = children.as(node, Section) orelse continue;
        if (section._tag == tag) return section;
    }
    return null;
}

fn lastTBody(self: *Table) ?*Section {
    var next = self.asNode().lastChild();
    while (next) |node| : (next = node.previousSibling()) {
        const section = children.as(node, Section) orelse continue;
        if (section._tag == .tbody) return section;
    }
    return null;
}

fn getTHead(self: *Table) ?*Section {
    return self.findSection(.thead);
}

fn setTHead(self: *Table, head_: ?*Section, frame: *Frame) !void {
    if (head_) |head| {
        if (head._tag != .thead) return error.HierarchyError;
    }
    try self.deleteTHead(frame);
    if (head_) |head| try self.insertTHead(head, frame);
}

fn createTHead(self: *Table, frame: *Frame) !*Section {
    if (self.getTHead()) |head| return head;
    const head = try children.create(self.asNode(), Section, "thead", frame);
    try self.insertTHead(head, frame);
    return head;
}

fn deleteTHead(self: *Table, frame: *Frame) !void {
    const head = self.getTHead() orelse return;
    _ = try self.asNode().removeChild(head.asNode(), frame);
}

/// A thead goes before the first element child that is neither a caption nor a
/// colgroup.
fn insertTHead(self: *Table, head: *Section, frame: *Frame) !void {
    var next = self.asNode().firstChild();
    while (next) |node| : (next = node.nextSibling()) {
        if (node.is(Element) == null or children.as(node, Caption) != null) continue;
        if (children.as(node, Column)) |column| {
            if (column._tag == .colgroup) continue;
        }
        break;
    }
    _ = try self.asNode().insertBefore(head.asNode(), next, frame);
}

fn getTFoot(self: *Table) ?*Section {
    return self.findSection(.tfoot);
}

fn setTFoot(self: *Table, foot_: ?*Section, frame: *Frame) !void {
    if (foot_) |foot| {
        if (foot._tag != .tfoot) return error.HierarchyError;
    }
    try self.deleteTFoot(frame);
    if (foot_) |foot| _ = try self.asNode().appendChild(foot.asNode(), frame);
}

fn createTFoot(self: *Table, frame: *Frame) !*Section {
    if (self.getTFoot()) |foot| return foot;
    const foot = try children.create(self.asNode(), Section, "tfoot", frame);
    _ = try self.asNode().appendChild(foot.asNode(), frame);
    return foot;
}

fn deleteTFoot(self: *Table, frame: *Frame) !void {
    const foot = self.getTFoot() orelse return;
    _ = try self.asNode().removeChild(foot.asNode(), frame);
}

fn getTBodies(self: *Table, frame: *Frame) !*collections.HTMLCollection {
    const live = collections.NodeLive(.child_tag).init(self.asNode(), .tbody, frame);
    return live.runtimeGenericWrap(frame);
}

/// The new tbody goes right after the last tbody child, or at the end.
fn createTBody(self: *Table, frame: *Frame) !*Section {
    const body = try children.create(self.asNode(), Section, "tbody", frame);
    const reference = if (self.lastTBody()) |last| last.asNode().nextSibling() else null;
    _ = try self.asNode().insertBefore(body.asNode(), reference, frame);
    return body;
}

fn getRows(self: *Table, frame: *Frame) !*collections.HTMLCollection {
    const live = collections.NodeLive(.table_rows).init(self.asNode(), {}, frame);
    return live.runtimeGenericWrap(frame);
}

fn insertRow(self: *Table, index_: ?i32, frame: *Frame) !*Row {
    const index = index_ orelse -1;
    if (index < -1) return error.IndexSizeError;

    var walker = RowWalker.init(self.asNode(), .{});
    var count: i32 = 0;
    var target: ?*Node = null;
    var last: ?*Node = null;
    while (walker.next()) |row| {
        if (count == index) target = row;
        count += 1;
        last = row;
    }
    if (index > count) return error.IndexSizeError;

    const row = try children.create(self.asNode(), Row, "tr", frame);
    if (target) |reference| {
        _ = try reference.parentNode().?.insertBefore(row.asNode(), reference, frame);
    } else if (last) |reference| {
        _ = try reference.parentNode().?.appendChild(row.asNode(), frame);
    } else if (self.lastTBody()) |body| {
        _ = try body.asNode().appendChild(row.asNode(), frame);
    } else {
        const body = try children.create(self.asNode(), Section, "tbody", frame);
        _ = try body.asNode().appendChild(row.asNode(), frame);
        _ = try self.asNode().appendChild(body.asNode(), frame);
    }
    return row;
}

fn deleteRow(self: *Table, index: i32, frame: *Frame) !void {
    if (index < -1) return error.IndexSizeError;

    var walker = RowWalker.init(self.asNode(), .{});
    var count: i32 = 0;
    var found: ?*Node = null;
    while (walker.next()) |row| {
        if (index == -1 or count == index) found = row;
        if (count == index) break;
        count += 1;
    }
    const row = found orelse {
        if (index == -1) return;
        return error.IndexSizeError;
    };
    _ = try row.parentNode().?.removeChild(row, frame);
}

pub fn rowIndex(self: *Table, row: *Node) i32 {
    var walker = RowWalker.init(self.asNode(), .{});
    var index: i32 = 0;
    while (walker.next()) |node| : (index += 1) {
        if (node == row) return index;
    }
    return -1;
}

/// A table's rows in specification order: thead rows, then rows that are
/// children of the table or of a tbody, then tfoot rows.
pub const RowWalker = struct {
    _root: *Node,
    _phase: enum { head, body, foot } = .head,
    /// Next child of the table to look at.
    _child: ?*Node,
    /// Next candidate inside the current section.
    _row: ?*Node = null,

    pub fn init(root: *Node, _: struct {}) RowWalker {
        return .{ ._root = root, ._child = root.firstChild() };
    }

    pub fn next(self: *RowWalker) ?*Node {
        while (true) {
            while (self._row) |node| {
                self._row = node.nextSibling();
                if (children.as(node, Row) != null) return node;
            }

            const child = self._child orelse {
                self._phase = switch (self._phase) {
                    .head => .body,
                    .body => .foot,
                    .foot => return null,
                };
                self._child = self._root.firstChild();
                continue;
            };
            self._child = child.nextSibling();

            const section: ?Element.Tag = if (children.as(child, Section)) |found| found._tag else null;
            switch (self._phase) {
                .head => if (section == .thead) {
                    self._row = child.firstChild();
                },
                .body => if (children.as(child, Row) != null) {
                    return child;
                } else if (section == .tbody) {
                    self._row = child.firstChild();
                },
                .foot => if (section == .tfoot) {
                    self._row = child.firstChild();
                },
            }
        }
    }

    pub fn reset(self: *RowWalker) void {
        self.* = init(self._root, .{});
    }

    pub fn clone(self: *const RowWalker) RowWalker {
        return init(self._root, .{});
    }

    pub fn contains(self: *const RowWalker, target: *Node) bool {
        if (children.as(target, Row) == null) return false;
        const parent = target.parentNode() orelse return false;
        if (parent == self._root) return true;
        return children.as(parent, Section) != null and parent.parentNode() == self._root;
    }
};

pub const JsApi = struct {
    // BEGIN GENERATED WEBIDL BINDINGS
    pub const @"align" = bridge.accessor(AttributeReflection.String(Table, "align").get, AttributeReflection.String(Table, "align").set, .{});
    pub const border = bridge.accessor(AttributeReflection.String(Table, "border").get, AttributeReflection.String(Table, "border").set, .{});
    pub const frame = bridge.accessor(AttributeReflection.String(Table, "frame").get, AttributeReflection.String(Table, "frame").set, .{});
    pub const rules = bridge.accessor(AttributeReflection.String(Table, "rules").get, AttributeReflection.String(Table, "rules").set, .{});
    pub const summary = bridge.accessor(AttributeReflection.String(Table, "summary").get, AttributeReflection.String(Table, "summary").set, .{});
    pub const width = bridge.accessor(AttributeReflection.String(Table, "width").get, AttributeReflection.String(Table, "width").set, .{});
    // END GENERATED WEBIDL BINDINGS
    pub const bridge = js.Bridge(Table);

    pub const Meta = struct {
        pub const name = "HTMLTableElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
    pub const bgColor = bridge.accessor(Reflection.LegacyNullString(Table, "bgcolor").get, Reflection.LegacyNullString(Table, "bgcolor").set, .{});
    pub const cellPadding = bridge.accessor(Reflection.LegacyNullString(Table, "cellpadding").get, Reflection.LegacyNullString(Table, "cellpadding").set, .{});
    pub const cellSpacing = bridge.accessor(Reflection.LegacyNullString(Table, "cellspacing").get, Reflection.LegacyNullString(Table, "cellspacing").set, .{});

    pub const caption = bridge.accessor(Table.getCaption, Table.setCaption, .{ .dom_exception = true });
    pub const createCaption = bridge.function(Table.createCaption, .{ .dom_exception = true });
    pub const deleteCaption = bridge.function(Table.deleteCaption, .{ .dom_exception = true });
    pub const tHead = bridge.accessor(Table.getTHead, Table.setTHead, .{ .dom_exception = true });
    pub const createTHead = bridge.function(Table.createTHead, .{ .dom_exception = true });
    pub const deleteTHead = bridge.function(Table.deleteTHead, .{ .dom_exception = true });
    pub const tFoot = bridge.accessor(Table.getTFoot, Table.setTFoot, .{ .dom_exception = true });
    pub const createTFoot = bridge.function(Table.createTFoot, .{ .dom_exception = true });
    pub const deleteTFoot = bridge.function(Table.deleteTFoot, .{ .dom_exception = true });
    pub const tBodies = bridge.accessor(Table.getTBodies, null, .{ .cache = .{ .private = "t_bodies" } });
    pub const createTBody = bridge.function(Table.createTBody, .{ .dom_exception = true });
    pub const rows = bridge.accessor(Table.getRows, null, .{ .cache = .{ .private = "rows" } });
    pub const insertRow = bridge.function(Table.insertRow, .{ .dom_exception = true });
    pub const deleteRow = bridge.function(Table.deleteRow, .{ .dom_exception = true });
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTML.Table and value elements" {
    try testing.htmlRunner("regression/table_and_value_elements.html", .{});
}
