const std = @import("std");

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const String = @import("../../../../../support/string.zig").String;

const TableCell = @This();

_tag_name: String,
_tag: Element.Tag,
_proto: *HtmlElement,

pub fn asElement(self: *TableCell) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *TableCell) *Node {
    return self.asElement().asNode();
}

pub fn getColSpan(self: *TableCell) u32 {
    const attr = self.asElement().getAttributeSafe(comptime .wrap("colspan")) orelse return 1;
    const v = std.fmt.parseUnsigned(u32, attr, 10) catch return 1;
    if (v == 0) return 1;
    return @min(v, 1000);
}

pub fn setColSpan(self: *TableCell, value: u32, frame: *Frame) !void {
    const str = try std.fmt.allocPrint(frame.call_arena, "{d}", .{value});
    try self.asElement().setAttributeSafe(comptime .wrap("colspan"), .wrap(str), frame);
}

pub fn getRowSpan(self: *TableCell) u32 {
    const attr = self.asElement().getAttributeSafe(comptime .wrap("rowspan")) orelse return 1;
    const v = std.fmt.parseUnsigned(u32, attr, 10) catch return 1;
    return @min(v, 65534);
}

pub fn setRowSpan(self: *TableCell, value: u32, frame: *Frame) !void {
    const str = try std.fmt.allocPrint(frame.call_arena, "{d}", .{value});
    try self.asElement().setAttributeSafe(comptime .wrap("rowspan"), .wrap(str), frame);
}

const AttributeReflection = @import("AttributeReflection.zig");

pub const JsApi = struct {
    // BEGIN GENERATED WEBIDL BINDINGS
    pub const headers = bridge.accessor(AttributeReflection.String(TableCell, "headers").get, AttributeReflection.String(TableCell, "headers").set, .{});
    pub const abbr = bridge.accessor(AttributeReflection.String(TableCell, "abbr").get, AttributeReflection.String(TableCell, "abbr").set, .{});
    pub const @"align" = bridge.accessor(AttributeReflection.String(TableCell, "align").get, AttributeReflection.String(TableCell, "align").set, .{});
    pub const axis = bridge.accessor(AttributeReflection.String(TableCell, "axis").get, AttributeReflection.String(TableCell, "axis").set, .{});
    pub const height = bridge.accessor(AttributeReflection.String(TableCell, "height").get, AttributeReflection.String(TableCell, "height").set, .{});
    pub const width = bridge.accessor(AttributeReflection.String(TableCell, "width").get, AttributeReflection.String(TableCell, "width").set, .{});
    pub const ch = bridge.accessor(AttributeReflection.String(TableCell, "char").get, AttributeReflection.String(TableCell, "char").set, .{});
    pub const chOff = bridge.accessor(AttributeReflection.String(TableCell, "charoff").get, AttributeReflection.String(TableCell, "charoff").set, .{});
    pub const noWrap = bridge.accessor(AttributeReflection.Boolean(TableCell, "nowrap").get, AttributeReflection.Boolean(TableCell, "nowrap").set, .{});
    pub const vAlign = bridge.accessor(AttributeReflection.String(TableCell, "valign").get, AttributeReflection.String(TableCell, "valign").set, .{});
    // END GENERATED WEBIDL BINDINGS
    pub const bridge = js.Bridge(TableCell);

    pub const Meta = struct {
        pub const name = "HTMLTableCellElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const colSpan = bridge.accessor(TableCell.getColSpan, TableCell.setColSpan, .{});
    pub const rowSpan = bridge.accessor(TableCell.getRowSpan, TableCell.setRowSpan, .{});
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTML.TableCell" {
    try testing.htmlRunner("element/html/tablecell.html", .{});
}
