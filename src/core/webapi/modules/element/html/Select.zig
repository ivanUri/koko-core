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

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");
const collections = @import("../../collections/collections.zig");
const Form = @import("Form.zig");
const Event = @import("../../event/Event.zig");
const ValidityState = @import("ValidityState.zig");
pub const Option = @import("Option.zig");

const Select = @This();

_proto: *HtmlElement,
_selected_index_set: bool = false,
_custom_validity: ?[]const u8 = null,
_validity: ?*ValidityState = null,

pub fn asElement(self: *Select) *Element {
    return self._proto._proto;
}
pub fn asConstElement(self: *const Select) *const Element {
    return self._proto._proto;
}
pub fn asNode(self: *Select) *Node {
    return self.asElement().asNode();
}
pub fn asConstNode(self: *const Select) *const Node {
    return self.asConstElement().asConstNode();
}

// Resolves the option whose selectedness contributes to the select's value
// per HTML §form-elements§selectedness-setting-algorithm: an explicitly
// selected non-disabled option, falling back to the first non-disabled
// option in tree order. Returns null if there is no candidate (zero options
// or every option disabled), in which case the select has no selectedness
// and contributes no entry to a FormData set.
pub fn effectiveOption(self: *const Select) ?*Option {
    var first_option: ?*Option = null;
    var iter = self.optionTree();
    while (iter.next()) |child| {
        const option = child.is(Option) orelse continue;
        if (option.getDisabled()) continue;
        if (option.getSelected()) return option;
        if (first_option == null) first_option = option;
    }
    if (self._selected_index_set or self.getMultiple()) return null;
    return first_option;
}

pub fn getValue(self: *Select, frame: *Frame) []const u8 {
    if (self.effectiveOption()) |opt| {
        return opt.getValue(frame);
    }
    return "";
}

pub fn setValue(self: *Select, value: []const u8, frame: *Frame) !void {
    // Find option with matching value and select it
    // Note: This updates the current state (_selected), not the default state (attribute)
    // Setting value selects the first match and deselects every other option.
    self._selected_index_set = true;
    var found = false;
    var iter = self.optionIterator(frame);
    while (iter.next()) |child| {
        const option = child.is(Option) orelse continue;
        const selected = !found and std.mem.eql(u8, option.getValue(frame), value);
        option._selected = selected;
        if (selected) found = true;
    }
}

pub fn getSelectedIndex(self: *Select) i32 {
    var index: i32 = 0;
    const selected = self.effectiveOption() orelse return -1;
    var iter = self.optionTree();
    while (iter.next()) |child| {
        const option = child.is(Option) orelse continue;
        if (option == selected) return index;
        index += 1;
    }
    return -1;
}

pub fn setSelectedIndex(self: *Select, index: i32) !void {
    // Mark that selectedIndex has been explicitly set
    self._selected_index_set = true;

    // Select option at given index
    // Note: This updates the current state (_selected), not the default state (attribute)
    var current_index: i32 = 0;
    var iter = self.optionTree();
    while (iter.next()) |child| {
        const option = child.is(Option) orelse continue;
        if (current_index == index) {
            option._selected = true;
        } else {
            option._selected = false;
        }
        current_index += 1;
    }
}

/// Apply the selectedness-setting algorithm for an option owned by this
/// select. A select without `multiple` may have at most one selected option;
/// changing `option.selected` must therefore update the other options in the
/// same select, while a multiple select preserves their independent state.
pub fn setOptionSelected(self: *Select, target: *Option, selected: bool, frame: *Frame) !void {
    if (selected and !self.getMultiple()) {
        var iter = self.optionTree();
        while (iter.next()) |child| {
            const option = child.is(Option) orelse continue;
            if (option != target) option._selected = false;
        }
    }
    target._selected = selected;
    frame.domChanged();
}

pub fn getMultiple(self: *const Select) bool {
    return self.asConstElement().getAttributeSafe(comptime .wrap("multiple")) != null;
}

// https://html.spec.whatwg.org/multipage/form-elements.html#dom-select-type
pub fn getType(self: *const Select) []const u8 {
    return if (self.getMultiple()) "select-multiple" else "select-one";
}

pub fn setMultiple(self: *Select, multiple: bool, frame: *Frame) !void {
    if (multiple) {
        try self.asElement().setAttributeSafe(comptime .wrap("multiple"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("multiple"), frame);
    }
}

pub fn getDisabled(self: *const Select) bool {
    return self.asConstElement().isDisabled();
}

pub fn setDisabled(self: *Select, disabled: bool, frame: *Frame) !void {
    if (disabled) {
        try self.asElement().setAttributeSafe(comptime .wrap("disabled"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("disabled"), frame);
    }
}

pub fn getName(self: *const Select) []const u8 {
    return self.asConstElement().getAttributeSafe(comptime .wrap("name")) orelse "";
}

pub fn setName(self: *Select, name: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("name"), .wrap(name), frame);
}

pub fn getSize(self: *const Select) u32 {
    const s = self.asConstElement().getAttributeSafe(comptime .wrap("size")) orelse return 0;

    const trimmed = std.mem.trimStart(u8, s, &std.ascii.whitespace);

    var end: usize = 0;
    for (trimmed) |b| {
        if (!std.ascii.isDigit(b)) {
            break;
        }
        end += 1;
    }
    if (end == 0) {
        return 0;
    }
    return std.fmt.parseInt(u32, trimmed[0..end], 10) catch 0;
}

pub fn setSize(self: *Select, size: u32, frame: *Frame) !void {
    const size_string = try std.fmt.allocPrint(frame.call_arena, "{d}", .{size});
    try self.asElement().setAttributeSafe(comptime .wrap("size"), .wrap(size_string), frame);
}

pub fn getRequired(self: *const Select) bool {
    return self.asConstElement().getAttributeSafe(comptime .wrap("required")) != null;
}

pub fn setRequired(self: *Select, required: bool, frame: *Frame) !void {
    if (required) {
        try self.asElement().setAttributeSafe(comptime .wrap("required"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("required"), frame);
    }
}

pub fn item(self: *Select, index: u32, frame: *Frame) !?*Option {
    const element = (try self.getOptions(frame)).getAtIndex(index, frame) orelse return null;
    return element.is(Option);
}

pub fn namedItem(self: *Select, name: []const u8, frame: *Frame) !?*Option {
    const element = (try self.getOptions(frame)).getByName(name, frame) orelse return null;
    return element.is(Option);
}

/// HTMLSelectElement's indexed setter is the same option-list replacement
/// algorithm exposed by HTMLOptionsCollection: replace an existing option,
/// append at length, remove for null, and ignore indexes beyond length.
pub fn setItem(self: *Select, index: u32, option: ?*Option, frame: *Frame) !void {
    const length = self.getLength();
    if (index > length) return;

    const current = try self.item(index, frame);
    if (option) |new_option| {
        if (current) |old_option| {
            if (old_option == new_option) return;
            _ = try self.asNode().replaceChild(new_option.asNode(), old_option.asNode(), frame);
        } else {
            _ = try self.asNode().appendChild(new_option.asNode(), frame);
        }
    } else if (current) |old_option| {
        _ = try self.asNode().removeChild(old_option.asNode(), frame);
    }
}

const OptionBefore = union(enum) {
    element: *Element,
    index: i32,
};

fn addWebIDL(self: *Select, element: *Element, before: ?js.WebIDLUnion.InterfaceOrLong(Element), frame: *Frame) !void {
    const resolved: ?OptionBefore = if (before) |arg| switch (arg.value) {
        .object => |el| .{ .element = el },
        .number => |index| .{ .index = index },
    } else null;
    return self.add(element, resolved, frame);
}

fn removeWebIDL(self: *Select, args: []const js.Value, frame: *Frame) !void {
    const signature = try js.WebIDLOverload.select(&.{
        .{ .required = 0, .maximum = 0 },
        .{ .required = 1, .maximum = 1 },
    }, args.len);
    if (signature == 0) return self.remove(null, frame);
    const index = try js.WebIDLInteger.fromNumber(i32, try args[0].toF64(), .modulo);
    return self.remove(index, frame);
}

pub fn add(self: *Select, element: *Element, before: ?OptionBefore, frame: *Frame) !void {
    if (element.is(Option) == null and element.is(HtmlElement.OptGroup) == null) return error.TypeError;
    const reference: ?*Element = if (before) |b| switch (b) {
        .element => |el| el,
        .index => |index| if (index >= 0) blk: {
            const option = try self.item(@intCast(index), frame) orelse break :blk null;
            break :blk option.asElement();
        } else null,
    } else null;
    const parent = if (reference) |el| blk: {
        var ancestor = el.asNode().parentNode();
        while (ancestor) |node| : (ancestor = node.parentNode()) {
            if (node == self.asNode()) break :blk el.asNode().parentNode().?;
        }
        return error.NotFound;
    } else self.asNode();
    _ = try parent.insertBefore(element.asNode(), if (reference) |el| el.asNode() else null, frame);
}

pub fn remove(self: *Select, index: ?i32, frame: *Frame) !void {
    if (index) |i| {
        if (i < 0) return;
        if (try self.item(@intCast(i), frame)) |option| option.asElement().remove(frame);
    } else self.asElement().remove(frame);
}

/// HTMLSelectElement.length: truncate the options or append empty ones.
pub fn setLength(self: *Select, length: u32, frame: *Frame) !void {
    var current = self.getLength();
    while (current > length) : (current -= 1) {
        const last = try self.item(current - 1, frame) orelse return;
        last.asElement().remove(frame);
    }
    // HTML ignores requests to grow past 100,000 options.
    if (length > 100_000) return;
    while (current < length) : (current += 1) {
        const option = try frame.createElementNS(.html, "option", null);
        _ = try self.asNode().appendChild(option, frame);
    }
}

pub fn resetState(self: *Select, frame: *Frame) void {
    self._selected_index_set = false;
    var iter = self.optionIterator(frame);
    while (iter.next()) |el| {
        const option = el.is(Option) orelse continue;
        option._selected = option._default_selected;
    }
    frame.domChanged();
}

const TreeWalker = @import("../../dom/TreeWalker.zig");

fn optionTree(self: *const Select) TreeWalker.FullExcludeSelf.Elements {
    return TreeWalker.FullExcludeSelf.Elements.init(@constCast(self.asConstNode()), .{});
}

fn optionIterator(self: *Select, frame: *Frame) collections.NodeLive(.tag) {
    return collections.NodeLive(.tag).init(self.asNode(), .option, frame);
}

pub fn getOptions(self: *Select, frame: *Frame) !*collections.HTMLOptionsCollection {
    // Include options nested in optgroup elements.
    const node_live = self.optionIterator(frame);
    const html_collection = try node_live.runtimeGenericWrap(frame);

    // Create and return HTMLOptionsCollection
    return frame._factory.create(collections.HTMLOptionsCollection{
        ._proto = html_collection,
        ._select = self,
    });
}

pub fn getLength(self: *Select) u32 {
    var i: u32 = 0;
    var it = self.optionTree();
    while (it.next()) |child| {
        if (child.is(Option) != null) {
            i += 1;
        }
    }
    return i;
}

pub fn getSelectedOptions(self: *Select, frame: *Frame) !collections.NodeLive(.selected_options) {
    return collections.NodeLive(.selected_options).init(self.asNode(), {}, frame);
}

pub fn getForm(self: *Select, frame: *Frame) ?*Form {
    const element = self.asElement();

    // If form attribute exists, ONLY use that (even if it references nothing)
    if (element.getAttributeSafe(comptime .wrap("form"))) |form_id| {
        if (frame.document.getElementById(form_id, frame)) |form_element| {
            return form_element.is(Form);
        }
        // form attribute present but invalid - no form owner
        return null;
    }

    // No form attribute - traverse ancestors looking for a <form>
    var node = element.asNode()._parent;
    while (node) |n| {
        if (n.is(Element.Html.Form)) |form| {
            return form;
        }
        node = n._parent;
    }

    return null;
}

pub fn getLabels(self: *Select, frame: *Frame) !js.Array {
    return @import("Label.zig").getControlLabels(self.asElement(), frame);
}

// Constraint validation
// https://html.spec.whatwg.org/multipage/form-control-infrastructure.html#the-constraint-validation-api

pub fn getWillValidate(self: *const Select) bool {
    return !self.getDisabled();
}

pub fn getValidity(self: *Select, frame: *Frame) !*ValidityState {
    if (self._validity) |v| return v;
    const v = try frame._factory.create(ValidityState{ ._owner = self.asElement() });
    self._validity = v;
    return v;
}

pub fn getValidationMessage(self: *const Select) []const u8 {
    if (!self.getWillValidate()) return "";
    if (self._custom_validity) |msg| return msg;
    if (self.suffersValueMissing()) return "Please select an item in the list.";
    return "";
}

pub fn checkValidity(self: *Select, frame: *Frame) !bool {
    if (!self.getWillValidate()) return true;
    const v = ValidityState{ ._owner = self.asElement() };
    if (v.getValid(frame)) return true;

    const event = try Event.initTrusted(comptime .wrap("invalid"), .{ .cancelable = true }, frame._page);
    try frame._event_manager.dispatch(self.asElement().asEventTarget(), event);
    return false;
}

pub fn reportValidity(self: *Select, frame: *Frame) !bool {
    return self.checkValidity(frame);
}

pub fn setCustomValidity(self: *Select, message: []const u8, frame: *Frame) !void {
    if (message.len == 0) {
        self._custom_validity = null;
    } else {
        self._custom_validity = try frame.dupeString(message);
    }
}

pub fn hasCustomValidity(self: *const Select) bool {
    return self._custom_validity != null;
}

pub fn suffersValueMissing(self: *const Select) bool {
    if (!self.getWillValidate()) return false;
    if (!self.getRequired()) return false;
    // No selectable option ⇒ no value to submit.
    const opt = self.effectiveOption() orelse return true;
    // The selected option's `value` attribute (`opt._value`) is what matters
    // for the missing-value check; an explicit `value=""` is the canonical
    // placeholder pattern. When `value=` is absent the option's text would
    // be submitted, so it is not "missing" in the constraint-validation
    // sense.
    if (opt._value) |v| return v.len == 0;
    return false;
}

const AttributeReflection = @import("AttributeReflection.zig");

pub fn showPicker(_: *Select, _: *Frame) !void {}

pub const JsApi = struct {
    pub const autocomplete = bridge.accessor(AttributeReflection.String(Select, "autocomplete").get, AttributeReflection.String(Select, "autocomplete").set, .{});
    pub const bridge = js.Bridge(Select);

    pub const Meta = struct {
        pub const name = "HTMLSelectElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const value = bridge.accessor(Select.getValue, Select.setValue, .{});
    pub const @"type" = bridge.accessor(Select.getType, null, .{});
    pub const selectedIndex = bridge.accessor(Select.getSelectedIndex, Select.setSelectedIndex, .{});
    pub const multiple = bridge.accessor(Select.getMultiple, Select.setMultiple, .{});
    pub const disabled = bridge.accessor(Select.getDisabled, Select.setDisabled, .{});
    pub const name = bridge.accessor(Select.getName, Select.setName, .{});
    pub const required = bridge.accessor(Select.getRequired, Select.setRequired, .{});
    pub const options = bridge.accessor(Select.getOptions, null, .{ .cache = .{ .private = "options" } });
    pub const item = bridge.function(Select.item, .{});
    pub const namedItem = bridge.function(Select.namedItem, .{});
    pub const @"[int]" = bridge.indexedWithSetterDeleter(Select.item, null, Select.setItem, null, .{ .null_as_undefined = true });
    pub const add = bridge.function(Select.addWebIDL, .{ .dom_exception = true });
    pub const remove = bridge.function(Select.removeWebIDL, .{ .length = 0, .dom_exception = true });
    pub const selectedOptions = bridge.accessor(Select.getSelectedOptions, null, .{});
    pub const form = bridge.accessor(Select.getForm, null, .{});
    pub const size = bridge.accessor(Select.getSize, Select.setSize, .{});
    pub const length = bridge.accessor(Select.getLength, Select.setLength, .{});
    pub const labels = bridge.accessor(Select.getLabels, null, .{});
    pub const willValidate = bridge.accessor(Select.getWillValidate, null, .{});
    pub const validity = bridge.accessor(Select.getValidity, null, .{});
    pub const validationMessage = bridge.accessor(Select.getValidationMessage, null, .{});
    pub const checkValidity = bridge.function(Select.checkValidity, .{});
    pub const reportValidity = bridge.function(Select.reportValidity, .{});
    pub const setCustomValidity = bridge.function(Select.setCustomValidity, .{});
    pub const showPicker = bridge.function(Select.showPicker, .{ .length = 0, .dom_exception = true });
};

pub const Build = struct {
    pub fn created(_: *Node, _: *Frame) !void {
        // No initialization needed - disabled is lazy from attribute
    }
};

const std = @import("std");
const testing = @import("../../../../../testing/testing.zig");
test "WebApi: HTML.Select" {
    try testing.htmlRunner("element/html/select.html", .{});
    try testing.htmlRunner("element/html/select-validity.html", .{});
}
test "WebApi: HTML.Select option selectedness" {
    try testing.htmlRunner("regression/select_option_selectedness.html", .{});
}
test "WebApi: HTML.Select indexed setter" {
    try testing.htmlRunner("regression/html_form_indexed_properties.html", .{});
}
