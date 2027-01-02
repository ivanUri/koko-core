const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");
const popover = @import("../popover.zig");
const String = @import("../../../../../support/string.zig").String;

const Details = @This();

_proto: *HtmlElement,
/// Openness last reported, so that only transitions are announced.
_open: bool = false,

pub fn asElement(self: *Details) *Element {
    return self._proto._proto;
}
pub fn asConstElement(self: *const Details) *const Element {
    return self._proto._proto;
}
pub fn asNode(self: *Details) *Node {
    return self.asElement().asNode();
}

pub fn getOpen(self: *const Details) bool {
    return self.asConstElement().getAttributeSafe(comptime .wrap("open")) != null;
}

pub fn setOpen(self: *Details, open: bool, frame: *Frame) !void {
    if (open) {
        try self.asElement().setAttributeSafe(comptime .wrap("open"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("open"), frame);
    }
}

pub fn getName(self: *const Details) []const u8 {
    return self.asConstElement().getAttributeSafe(comptime .wrap("name")) orelse "";
}

pub fn setName(self: *Details, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("name"), .wrap(value), frame);
}

/// Opening or closing queues one `toggle` event, however the attribute changed.
pub const Build = struct {
    pub fn created(node: *@import("../../dom/Node.zig"), _: *Frame) !void {
        const details = node.as(Details);
        details._open = details.getOpen();
    }

    pub fn attributeChange(element: *Element, name: String, _: String, frame: *Frame) !void {
        if (!name.eql(comptime .wrap("open"))) return;
        // Rewriting the attribute's value while it is present is not a toggle.
        const details = element.is(Details) orelse return;
        if (details._open) return;
        details._open = true;
        try popover.queueToggle(element, .{ .old = "closed", .new = "open" }, frame);
    }

    pub fn attributeRemove(element: *Element, name: String, frame: *Frame) !void {
        if (!name.eql(comptime .wrap("open"))) return;
        const details = element.is(Details) orelse return;
        if (!details._open) return;
        details._open = false;
        try popover.queueToggle(element, .{ .old = "open", .new = "closed" }, frame);
    }
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(Details);

    pub const Meta = struct {
        pub const name = "HTMLDetailsElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const open = bridge.accessor(Details.getOpen, Details.setOpen, .{});
    pub const name = bridge.accessor(Details.getName, Details.setName, .{});
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTML.Details" {
    try testing.htmlRunner("element/html/details.html", .{});
}

test "WebApi: HTML.Summary click toggles parent details" {
    try testing.htmlRunner("element/html/summary_click.html", .{});
}
