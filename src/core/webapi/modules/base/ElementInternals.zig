//! ElementInternals for autonomous custom elements: the shadow root, form
//! association, submission value and custom validity. Custom states, the ARIA
//! mixin and the form-associated lifecycle callbacks are not implemented.
//! Approximations: reportValidity() is checkValidity() (headless, no UI to draw),
//! and the `state` argument of setFormValue() is not retained because there is
//! no form-restore lifecycle.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const Node = @import("../dom/Node.zig");
const Event = @import("Event.zig");
const ShadowRoot = @import("ShadowRoot.zig");
const Document = @import("../dom/Document.zig");
const Form = @import("../element/html/Form.zig");
const Custom = @import("../element/html/Custom.zig");
const ValidityState = @import("../element/html/ValidityState.zig");
const Label = @import("../element/html/Label.zig");

const ElementInternals = @This();

pub const Flags = struct {
    valueMissing: bool = false,
    typeMismatch: bool = false,
    patternMismatch: bool = false,
    tooLong: bool = false,
    tooShort: bool = false,
    rangeUnderflow: bool = false,
    rangeOverflow: bool = false,
    stepMismatch: bool = false,
    badInput: bool = false,
    customError: bool = false,

    pub fn any(self: Flags) bool {
        inline for (@typeInfo(Flags).@"struct".field_names) |name| {
            if (@field(self, name)) return true;
        }
        return false;
    }
};

_element: *Element,
/// Submitted under the element's name; null contributes no entry.
_value: ?[]const u8 = null,
_flags: Flags = .{},
_message: []const u8 = "",
_validity: ?*ValidityState = null,

/// HTMLElement.attachInternals().
pub fn attach(element: *Element, frame: *Frame) !*ElementInternals {
    const custom = element.is(Custom) orelse return error.NotSupported;
    const definition = custom._definition orelse return error.NotSupported;
    if (definition.internals_disabled or custom._internals != null) return error.NotSupported;
    const self = try frame._factory.create(ElementInternals{ ._element = element });
    custom._internals = self;
    return self;
}

fn formAssociated(self: *const ElementInternals) !void {
    const custom = self._element.is(Custom) orelse return error.NotSupported;
    const definition = custom._definition orelse return error.NotSupported;
    if (!definition.form_associated) return error.NotSupported;
}

pub fn getShadowRoot(self: *const ElementInternals, frame: *Frame) ?*ShadowRoot {
    return frame._element_shadow_roots.get(self._element);
}

pub fn setFormValue(self: *ElementInternals, value: ?js.Value, state: ?js.Value, frame: *Frame) !void {
    _ = state;
    try self.formAssociated();
    const submitted = value orelse return;
    // File and FormData values are not carried into submission.
    self._value = if (submitted.isNullOrUndefined() or submitted.isObject())
        null
    else
        try submitted.toStringSliceWithAlloc(frame.arena);
}

pub fn getForm(self: *const ElementInternals, frame: *Frame) !?*Form {
    try self.formAssociated();
    if (self._element.getAttributeSafe(comptime .wrap("form"))) |id| {
        // The form attribute names an element in the same tree, which is a
        // shadow root's tree for controls inside shadow DOM.
        const root = self._element.asNode().getRootNode(null);
        const target = if (root.is(ShadowRoot)) |shadow|
            shadow.getElementById(id, frame)
        else if (root.is(Document)) |document|
            document.getElementById(id, frame)
        else
            null;
        return (target orelse return null).is(Form);
    }
    var node: ?*Node = self._element.asNode()._parent;
    while (node) |n| : (node = n._parent) {
        if (n.is(Element.Html.Form)) |form| return form;
    }
    return null;
}

pub fn getLabels(self: *ElementInternals, frame: *Frame) !js.Array {
    try self.formAssociated();
    return Label.getControlLabels(self._element, frame);
}

pub fn getWillValidate(self: *const ElementInternals) !bool {
    try self.formAssociated();
    if (self._element.isDisabled() or self._element.hasAttributeSafe(comptime .wrap("readonly"))) return false;
    return true;
}

pub fn getValidity(self: *ElementInternals, frame: *Frame) !*ValidityState {
    try self.formAssociated();
    if (self._validity) |validity| return validity;
    const validity = try frame._factory.create(ValidityState{ ._owner = self._element });
    self._validity = validity;
    return validity;
}

pub fn getValidationMessage(self: *const ElementInternals) ![]const u8 {
    if (!try self.getWillValidate() or !self._flags.any()) return "";
    return self._message;
}

pub fn setValidity(self: *ElementInternals, flags: ?Flags, message: ?[]const u8, anchor: ?*Element, frame: *Frame) !void {
    _ = anchor;
    try self.formAssociated();
    const next = flags orelse Flags{};
    if (next.any() and message == null) return error.TypeError;
    self._flags = next;
    self._message = if (next.any()) try frame.dupeString(message.?) else "";
}

pub fn checkValidity(self: *ElementInternals, frame: *Frame) !bool {
    if (!try self.getWillValidate() or !self._flags.any()) return true;
    const event = try Event.initTrusted(.wrap("invalid"), .{ .cancelable = true }, frame._page);
    try frame._event_manager.dispatch(self._element.asEventTarget(), event);
    return false;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ElementInternals);

    pub const Meta = struct {
        pub const name = "ElementInternals";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const shadowRoot = bridge.accessor(ElementInternals.getShadowRoot, null, .{});
    pub const form = bridge.accessor(ElementInternals.getForm, null, .{ .dom_exception = true });
    pub const labels = bridge.accessor(ElementInternals.getLabels, null, .{ .dom_exception = true });
    pub const willValidate = bridge.accessor(ElementInternals.getWillValidate, null, .{ .dom_exception = true });
    pub const validity = bridge.accessor(ElementInternals.getValidity, null, .{ .dom_exception = true });
    pub const validationMessage = bridge.accessor(ElementInternals.getValidationMessage, null, .{ .dom_exception = true });
    pub const setFormValue = bridge.function(ElementInternals.setFormValue, .{ .dom_exception = true, .length = 1 });
    pub const setValidity = bridge.function(ElementInternals.setValidity, .{ .dom_exception = true });
    pub const checkValidity = bridge.function(ElementInternals.checkValidity, .{ .dom_exception = true });
    pub const reportValidity = bridge.function(ElementInternals.checkValidity, .{ .dom_exception = true });
};
