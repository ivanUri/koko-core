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

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const String = @import("../../../../../support/string.zig").String;

const Option = @This();

_proto: *HtmlElement,
_value: ?[]const u8 = null,
_selected: bool = false,
_default_selected: bool = false,
_disabled: bool = false,

pub fn asElement(self: *Option) *Element {
    return self._proto._proto;
}
pub fn asConstElement(self: *const Option) *const Element {
    return self._proto._proto;
}
pub fn asNode(self: *Option) *Node {
    return self.asElement().asNode();
}

fn ownerSelect(self: *Option) ?*HtmlElement.Select {
    var parent = self.asNode().parentNode();
    while (parent) |node| : (parent = node.parentNode()) {
        if (node.is(HtmlElement.Select)) |select| return select;
    }
    return null;
}

pub fn getForm(self: *Option, frame: *Frame) ?*HtmlElement.Form {
    const select = self.ownerSelect() orelse return null;
    return select.getForm(frame);
}

pub fn getIndex(self: *Option, frame: *Frame) !u32 {
    const select = self.ownerSelect() orelse return 0;
    const options = try select.getOptions(frame);
    var index: u32 = 0;
    while (index < options.length(frame)) : (index += 1) {
        if (options.getAtIndex(index, frame) == self.asElement()) return index;
    }
    return 0;
}

pub fn getValue(self: *Option, frame: *Frame) []const u8 {
    // If value attribute exists, use that; otherwise use text content (stripped)
    if (self._value) |v| {
        return v;
    }

    const node = self.asNode();
    const text = node.getTextContentAlloc(frame.call_arena) catch return "";
    return std.mem.trim(u8, text, &std.ascii.whitespace);
}

pub fn setValue(self: *Option, value: []const u8, frame: *Frame) !void {
    const owned = try frame.dupeString(value);
    try self.asElement().setAttributeSafe(comptime .wrap("value"), .wrap(owned), frame);
    self._value = owned;
}

pub fn getText(self: *const Option, frame: *Frame) []const u8 {
    const node: *Node = @constCast(self.asConstElement().asConstNode());
    return node.getTextContentAlloc(frame.call_arena) catch "";
}

pub fn setText(self: *Option, value: []const u8, frame: *Frame) !void {
    try self.asNode().setTextContent(value, frame);
}

pub fn getSelected(self: *const Option) bool {
    return self._selected;
}

pub fn setSelected(self: *Option, selected: bool, frame: *Frame) !void {
    // TODO: When setting selected=true, may need to unselect other options
    // in the parent <select> if it doesn't have multiple attribute
    self._selected = selected;
    frame.domChanged();
}

pub fn getDefaultSelected(self: *const Option) bool {
    return self._default_selected;
}

pub fn setDefaultSelected(self: *Option, selected: bool, frame: *Frame) !void {
    // `defaultSelected` reflects the option's `selected` content attribute.
    // Route the mutation through the DOM attribute machinery so the option
    // state, style invalidation, observers, and serialization stay in sync.
    if (selected) {
        try self.asElement().setAttributeSafe(comptime .wrap("selected"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("selected"), frame);
    }
}

pub fn getDisabled(self: *const Option) bool {
    return self._disabled;
}

pub fn setDisabled(self: *Option, disabled: bool, frame: *Frame) !void {
    self._disabled = disabled;
    if (disabled) {
        try self.asElement().setAttributeSafe(comptime .wrap("disabled"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("disabled"), frame);
    }
}

pub fn getName(self: *const Option) []const u8 {
    return self.asConstElement().getAttributeSafe(comptime .wrap("name")) orelse "";
}

pub fn setName(self: *Option, name: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("name"), .wrap(name), frame);
}

// https://html.spec.whatwg.org/multipage/form-elements.html#dom-option-label
pub fn getLabel(self: *const Option, frame: *Frame) []const u8 {
    if (self.asConstElement().getAttributeSafe(comptime .wrap("label"))) |label| {
        if (label.len != 0) return label;
    }
    return self.getText(frame);
}

pub fn setLabel(self: *Option, label: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("label"), .wrap(label), frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Option);

    pub const Meta = struct {
        pub const name = "HTMLOptionElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const value = bridge.accessor(Option.getValue, Option.setValue, .{});
    pub const label = bridge.accessor(Option.getLabel, Option.setLabel, .{});
    pub const text = bridge.accessor(Option.getText, Option.setText, .{});
    pub const selected = bridge.accessor(Option.getSelected, Option.setSelected, .{});
    pub const form = bridge.accessor(Option.getForm, null, .{});
    pub const index = bridge.accessor(Option.getIndex, null, .{});
    pub const defaultSelected = bridge.accessor(Option.getDefaultSelected, Option.setDefaultSelected, .{});
    pub const disabled = bridge.accessor(Option.getDisabled, Option.setDisabled, .{});
    pub const name = bridge.accessor(Option.getName, Option.setName, .{});
};

pub const Build = struct {
    pub fn created(node: *Node, _: *Frame) !void {
        var self = node.as(Option);
        const element = self.asElement();

        // Check for value attribute
        self._value = element.getAttributeSafe(comptime .wrap("value"));

        // Check for selected attribute
        self._default_selected = element.getAttributeSafe(comptime .wrap("selected")) != null;
        self._selected = self._default_selected;

        // Check for disabled attribute
        self._disabled = element.getAttributeSafe(comptime .wrap("disabled")) != null;
    }

    pub fn attributeChange(element: *Element, name: String, value: String, _: *Frame) !void {
        const attribute = std.meta.stringToEnum(enum { value, selected }, name.str()) orelse return;
        const self = element.as(Option);
        switch (attribute) {
            .value => self._value = value.str(),
            .selected => {
                self._default_selected = true;
                self._selected = true;
            },
        }
    }

    pub fn attributeRemove(element: *Element, name: String, _: *Frame) !void {
        const attribute = std.meta.stringToEnum(enum { value, selected }, name.str()) orelse return;
        const self = element.as(Option);
        switch (attribute) {
            .value => self._value = null,
            .selected => {
                self._default_selected = false;
                self._selected = false;
            },
        }
    }
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTML.Option" {
    try testing.htmlRunner("element/html/option.html", .{});
}
