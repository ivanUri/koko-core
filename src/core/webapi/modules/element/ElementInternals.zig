//! ElementInternals for autonomous custom elements: the shadow root, form
//! association, submission value, custom validity and custom states. The ARIA
//! mixin and the form-associated lifecycle callbacks are not implemented.
//! Approximations: reportValidity() is checkValidity() (headless, no UI to draw),
//! and the `state` argument of setFormValue() is not retained because there is
//! no form-restore lifecycle.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const Node = @import("../dom/Node.zig");
const Event = @import("../event/Event.zig");
const ShadowRoot = @import("../dom/ShadowRoot.zig");
const Document = @import("../dom/Document.zig");
const Form = @import("html/Form.zig");
const Custom = @import("html/Custom.zig");
const ValidityState = @import("html/ValidityState.zig");
const Label = @import("html/Label.zig");

const ElementInternals = @This();
const CustomStateSet = @import("CustomStateSet.zig");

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
_states: ?*CustomStateSet = null,
/// ARIA defaults set by the element. No accessibility tree consumes them yet.
_aria: std.StringHashMapUnmanaged([]const u8) = .empty,

pub fn AriaString(comptime key: []const u8) type {
    return struct {
        pub fn get(self: *const ElementInternals) ?[]const u8 {
            return self._aria.get(key);
        }
        pub fn set(self: *ElementInternals, value: ?[]const u8, frame: *Frame) !void {
            const text = value orelse {
                _ = self._aria.remove(key);
                return;
            };
            try self._aria.put(frame.arena, key, try frame.arena.dupe(u8, text));
        }
    };
}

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

pub fn getStates(self: *ElementInternals, frame: *Frame) !*CustomStateSet {
    if (self._states) |states| return states;
    const states = try frame._factory.create(CustomStateSet{});
    self._states = states;
    return states;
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

    pub const states = bridge.accessor(ElementInternals.getStates, null, .{});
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

    // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
    pub const ariaAtomic = bridge.accessor(ElementInternals.AriaString("ariaAtomic").get, ElementInternals.AriaString("ariaAtomic").set, .{});
    pub const ariaAutoComplete = bridge.accessor(ElementInternals.AriaString("ariaAutoComplete").get, ElementInternals.AriaString("ariaAutoComplete").set, .{});
    pub const ariaBrailleLabel = bridge.accessor(ElementInternals.AriaString("ariaBrailleLabel").get, ElementInternals.AriaString("ariaBrailleLabel").set, .{});
    pub const ariaBrailleRoleDescription = bridge.accessor(ElementInternals.AriaString("ariaBrailleRoleDescription").get, ElementInternals.AriaString("ariaBrailleRoleDescription").set, .{});
    pub const ariaBusy = bridge.accessor(ElementInternals.AriaString("ariaBusy").get, ElementInternals.AriaString("ariaBusy").set, .{});
    pub const ariaChecked = bridge.accessor(ElementInternals.AriaString("ariaChecked").get, ElementInternals.AriaString("ariaChecked").set, .{});
    pub const ariaColCount = bridge.accessor(ElementInternals.AriaString("ariaColCount").get, ElementInternals.AriaString("ariaColCount").set, .{});
    pub const ariaColIndex = bridge.accessor(ElementInternals.AriaString("ariaColIndex").get, ElementInternals.AriaString("ariaColIndex").set, .{});
    pub const ariaColIndexText = bridge.accessor(ElementInternals.AriaString("ariaColIndexText").get, ElementInternals.AriaString("ariaColIndexText").set, .{});
    pub const ariaColSpan = bridge.accessor(ElementInternals.AriaString("ariaColSpan").get, ElementInternals.AriaString("ariaColSpan").set, .{});
    pub const ariaCurrent = bridge.accessor(ElementInternals.AriaString("ariaCurrent").get, ElementInternals.AriaString("ariaCurrent").set, .{});
    pub const ariaDescription = bridge.accessor(ElementInternals.AriaString("ariaDescription").get, ElementInternals.AriaString("ariaDescription").set, .{});
    pub const ariaDisabled = bridge.accessor(ElementInternals.AriaString("ariaDisabled").get, ElementInternals.AriaString("ariaDisabled").set, .{});
    pub const ariaExpanded = bridge.accessor(ElementInternals.AriaString("ariaExpanded").get, ElementInternals.AriaString("ariaExpanded").set, .{});
    pub const ariaHasPopup = bridge.accessor(ElementInternals.AriaString("ariaHasPopup").get, ElementInternals.AriaString("ariaHasPopup").set, .{});
    pub const ariaHidden = bridge.accessor(ElementInternals.AriaString("ariaHidden").get, ElementInternals.AriaString("ariaHidden").set, .{});
    pub const ariaInvalid = bridge.accessor(ElementInternals.AriaString("ariaInvalid").get, ElementInternals.AriaString("ariaInvalid").set, .{});
    pub const ariaKeyShortcuts = bridge.accessor(ElementInternals.AriaString("ariaKeyShortcuts").get, ElementInternals.AriaString("ariaKeyShortcuts").set, .{});
    pub const ariaLabel = bridge.accessor(ElementInternals.AriaString("ariaLabel").get, ElementInternals.AriaString("ariaLabel").set, .{});
    pub const ariaLevel = bridge.accessor(ElementInternals.AriaString("ariaLevel").get, ElementInternals.AriaString("ariaLevel").set, .{});
    pub const ariaLive = bridge.accessor(ElementInternals.AriaString("ariaLive").get, ElementInternals.AriaString("ariaLive").set, .{});
    pub const ariaModal = bridge.accessor(ElementInternals.AriaString("ariaModal").get, ElementInternals.AriaString("ariaModal").set, .{});
    pub const ariaMultiLine = bridge.accessor(ElementInternals.AriaString("ariaMultiLine").get, ElementInternals.AriaString("ariaMultiLine").set, .{});
    pub const ariaMultiSelectable = bridge.accessor(ElementInternals.AriaString("ariaMultiSelectable").get, ElementInternals.AriaString("ariaMultiSelectable").set, .{});
    pub const ariaOrientation = bridge.accessor(ElementInternals.AriaString("ariaOrientation").get, ElementInternals.AriaString("ariaOrientation").set, .{});
    pub const ariaPlaceholder = bridge.accessor(ElementInternals.AriaString("ariaPlaceholder").get, ElementInternals.AriaString("ariaPlaceholder").set, .{});
    pub const ariaPosInSet = bridge.accessor(ElementInternals.AriaString("ariaPosInSet").get, ElementInternals.AriaString("ariaPosInSet").set, .{});
    pub const ariaPressed = bridge.accessor(ElementInternals.AriaString("ariaPressed").get, ElementInternals.AriaString("ariaPressed").set, .{});
    pub const ariaReadOnly = bridge.accessor(ElementInternals.AriaString("ariaReadOnly").get, ElementInternals.AriaString("ariaReadOnly").set, .{});
    pub const ariaRelevant = bridge.accessor(ElementInternals.AriaString("ariaRelevant").get, ElementInternals.AriaString("ariaRelevant").set, .{});
    pub const ariaRequired = bridge.accessor(ElementInternals.AriaString("ariaRequired").get, ElementInternals.AriaString("ariaRequired").set, .{});
    pub const ariaRoleDescription = bridge.accessor(ElementInternals.AriaString("ariaRoleDescription").get, ElementInternals.AriaString("ariaRoleDescription").set, .{});
    pub const ariaRowCount = bridge.accessor(ElementInternals.AriaString("ariaRowCount").get, ElementInternals.AriaString("ariaRowCount").set, .{});
    pub const ariaRowIndex = bridge.accessor(ElementInternals.AriaString("ariaRowIndex").get, ElementInternals.AriaString("ariaRowIndex").set, .{});
    pub const ariaRowIndexText = bridge.accessor(ElementInternals.AriaString("ariaRowIndexText").get, ElementInternals.AriaString("ariaRowIndexText").set, .{});
    pub const ariaRowSpan = bridge.accessor(ElementInternals.AriaString("ariaRowSpan").get, ElementInternals.AriaString("ariaRowSpan").set, .{});
    pub const ariaSelected = bridge.accessor(ElementInternals.AriaString("ariaSelected").get, ElementInternals.AriaString("ariaSelected").set, .{});
    pub const ariaSetSize = bridge.accessor(ElementInternals.AriaString("ariaSetSize").get, ElementInternals.AriaString("ariaSetSize").set, .{});
    pub const ariaSort = bridge.accessor(ElementInternals.AriaString("ariaSort").get, ElementInternals.AriaString("ariaSort").set, .{});
    pub const ariaValueMax = bridge.accessor(ElementInternals.AriaString("ariaValueMax").get, ElementInternals.AriaString("ariaValueMax").set, .{});
    pub const ariaValueMin = bridge.accessor(ElementInternals.AriaString("ariaValueMin").get, ElementInternals.AriaString("ariaValueMin").set, .{});
    pub const ariaValueNow = bridge.accessor(ElementInternals.AriaString("ariaValueNow").get, ElementInternals.AriaString("ariaValueNow").set, .{});
    pub const ariaValueText = bridge.accessor(ElementInternals.AriaString("ariaValueText").get, ElementInternals.AriaString("ariaValueText").set, .{});
    pub const role = bridge.accessor(ElementInternals.AriaString("role").get, ElementInternals.AriaString("role").set, .{});
};
