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
const builtin = @import("builtin");

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const EventManagerBase = @import("../../../../browser/EventManagerBase.zig");

const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const Document = @import("../../dom/Document.zig");
const HtmlElement = @import("../Html.zig");
const CustomElementDefinition = @import("../../custom-elements/CustomElementDefinition.zig");

const log = @import("../../../../../support/log.zig");
const String = @import("../../../../../support/string.zig").String;
const RealmLifecycleKernel = @import("../../../../../runtime/RealmLifecycleKernel.zig");

const Custom = @This();
pub const _webapi_html_element = true;
_proto: *HtmlElement,
_tag_name: String,
_definition: ?*CustomElementDefinition,
_upgrade_failed: bool = false,
_internals: ?*@import("../ElementInternals.zig") = null,
_connected_callback_invoked: bool = false,
_disconnected_callback_invoked: bool = false,

pub fn asElement(self: *Custom) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *Custom) *Node {
    return self.asElement().asNode();
}

pub fn invokeConnectedCallback(self: *Custom, frame: *Frame) void {
    if (comptime builtin.optimize == .debug) {
        std.debug.assert(frame.realmState() != .dead);
    }
    // Only invoke if we haven't already called it while connected
    if (self._connected_callback_invoked) {
        return;
    }

    self._connected_callback_invoked = true;
    self._disconnected_callback_invoked = false;
    self.invokeCallback("connectedCallback", .{}, frame);
}

pub fn invokeDisconnectedCallback(self: *Custom, frame: *Frame) void {
    if (comptime builtin.optimize == .debug) {
        std.debug.assert(frame.realmState() != .dead);
    }
    // Only invoke if we haven't already called it while disconnected
    if (self._disconnected_callback_invoked) {
        return;
    }

    self._disconnected_callback_invoked = true;
    self._connected_callback_invoked = false;
    self.invokeCallback("disconnectedCallback", .{}, frame);
}

pub fn invokeAttributeChangedCallback(self: *Custom, name: String, old_value: ?String, new_value: ?String, namespace: ?String, frame: *Frame) void {
    const definition = self._definition orelse return;
    if (!definition.isAttributeObserved(name)) {
        return;
    }
    self.invokeCallback("attributeChangedCallback", .{ name, old_value, new_value, namespace }, frame);
}

pub fn invokeAdoptedCallback(self: *Custom, old_document: *Document, new_document: *Document, frame: *Frame) void {
    self.invokeCallback("adoptedCallback", .{ old_document, new_document }, frame);
}

pub fn invokeAdoptedCallbackOnElement(element: *Element, old_document: *Document, new_document: *Document, frame: *Frame) void {
    if (element.is(Custom)) |custom| {
        custom.invokeAdoptedCallback(old_document, new_document, frame);
        return;
    }
    const definition = frame.getCustomizedBuiltInDefinition(element) orelse return;
    invokeCallbackOnElement(element, definition, "adoptedCallback", .{ old_document, new_document }, frame);
}

pub fn invokeConnectedCallbackOnElement(comptime from_parser: bool, element: *Element, frame: *Frame) !void {
    // Autonomous custom element
    if (element.is(Custom)) |custom| {
        if (custom._upgrade_failed) return;
        // If the element is undefined, check if a definition now exists and upgrade
        if (custom._definition == null) {
            const name = custom._tag_name.str();
            if (frame.window._custom_elements._definitions.get(name)) |definition| {
                const CustomElementRegistry = @import("../../custom-elements/CustomElementRegistry.zig");
                CustomElementRegistry.upgradeCustomElement(custom, definition, frame) catch |err| switch (err) {
                    error.CustomElementUpgradeDeferred => {
                        custom._definition = null;
                        CustomElementRegistry.scheduleUpgradeRetry(&frame.window._custom_elements, frame) catch {};
                    },
                    error.CustomElementConstructorFailed => {},
                };
                return;
            }
        }

        _ = from_parser;
        custom.invokeConnectedCallback(frame);
        return;
    }

    // Customized built-in element - check if it actually has a definition first
    const definition = frame.getCustomizedBuiltInDefinition(element) orelse return;

    _ = from_parser;

    // Parser-created elements can be synchronously upgraded before nodeComplete,
    // so all paths must respect the connected-callback state for this element.
    const gop = try frame._customized_builtin_connected_callback_invoked.getOrPut(
        frame.arena,
        element,
    );
    if (gop.found_existing) {
        return;
    }
    gop.value_ptr.* = {};

    _ = frame._customized_builtin_disconnected_callback_invoked.remove(element);
    invokeCallbackOnElement(element, definition, "connectedCallback", .{}, frame);
}

pub fn invokeDisconnectedCallbackOnElement(element: *Element, frame: *Frame) void {
    // Autonomous custom element
    if (element.is(Custom)) |custom| {
        custom.invokeDisconnectedCallback(frame);
        return;
    }

    // Customized built-in element - check if it actually has a definition first
    const definition = frame.getCustomizedBuiltInDefinition(element) orelse return;

    // Check if we've already invoked disconnectedCallback while disconnected
    const gop = frame._customized_builtin_disconnected_callback_invoked.getOrPut(
        frame.arena,
        element,
    ) catch return;
    if (gop.found_existing) return;
    gop.value_ptr.* = {};

    _ = frame._customized_builtin_connected_callback_invoked.remove(element);

    invokeCallbackOnElement(element, definition, "disconnectedCallback", .{}, frame);
}

pub fn invokeAttributeChangedCallbackOnElement(element: *Element, name: String, old_value: ?String, new_value: ?String, namespace: ?String, frame: *Frame) void {
    // Autonomous custom element
    if (element.is(Custom)) |custom| {
        custom.invokeAttributeChangedCallback(name, old_value, new_value, namespace, frame);
        return;
    }

    // Customized built-in element - check if attribute is observed
    const definition = frame.getCustomizedBuiltInDefinition(element) orelse return;
    if (!definition.isAttributeObserved(name)) return;
    invokeCallbackOnElement(element, definition, "attributeChangedCallback", .{ name, old_value, new_value, namespace }, frame);
}

fn invokeCallbackOnElement(element: *Element, definition: *CustomElementDefinition, comptime callback_name: [:0]const u8, args: anytype, frame: *Frame) void {
    _ = definition;

    if (comptime builtin.optimize == .debug) {
        std.debug.assert(frame.realmState() != .dead);
    }

    frame.js.execution.validateJsEntry(.allow_draining, .custom_element) catch {
        RealmLifecycleKernel.traceCeCallback("ce.callback.drop_stale", frame._frame_id, frame.realmEpoch(), frame.realmState());
        return;
    };

    var ls: js.Local.Scope = undefined;
    frame.js.localScope(&ls);
    defer ls.deinit();

    // Get the JS element object
    const js_val = ls.local.zigValueToJs(element, .{}) catch return;
    invokeJsCallback(js_val.toObject(), callback_name, args, &ls.local);
}

pub fn attachBuiltInDefinition(element: *Element, definition: *CustomElementDefinition, frame: *Frame, comptime invoke_constructor: bool) !void {
    if (frame.getCustomizedBuiltInDefinition(element) != null) return;
    const extends_tag = definition.extends orelse return;
    if (extends_tag != element.getTag()) return;

    // Attach the definition
    try frame.setCustomizedBuiltInDefinition(element, definition);

    // Reset callback flags since this is a fresh upgrade
    _ = frame._customized_builtin_connected_callback_invoked.remove(element);
    _ = frame._customized_builtin_disconnected_callback_invoked.remove(element);

    if (!comptime invoke_constructor) return;

    // Invoke constructor
    const prev_upgrading = frame._upgrading_element;
    const node = element.asNode();
    frame._upgrading_element = node;
    defer frame._upgrading_element = prev_upgrading;

    // PERFORMANCE OPTIMIZATION: This pattern is discouraged in general code.
    // Used here because: (1) multiple early returns before needing Local,
    // (2) called from both V8 callbacks (Local exists) and parser (no Local).
    // Prefer either: requiring *const js.Local parameter, OR always creating
    // Local.Scope upfront.
    var ls: ?js.Local.Scope = null;
    var local = blk: {
        if (frame.js.local) |l| {
            break :blk l;
        }
        ls = undefined;
        frame.js.localScope(&ls.?);
        break :blk &ls.?.local;
    };
    defer if (ls) |*_ls| {
        _ls.deinit();
    };

    var caught: js.TryCatch.Caught = undefined;
    _ = local.toLocal(definition.constructor).newInstance(&caught) catch |err| {
        log.warn(.js, "custom builtin ctor", .{ .name = definition.name, .err = err, .caught = caught });
        return;
    };
}

// Check if element has "is" attribute and attach customized built-in definition
pub fn checkAndAttachBuiltIn(element: *Element, frame: *Frame) !void {
    const is_value = element.getAttributeSafe(comptime .wrap("is")) orelse return;
    const custom_elements = frame.window.getCustomElements();
    const definition = custom_elements._definitions.get(is_value) orelse return;
    try attachBuiltInDefinition(element, definition, frame, true);
}

fn invokeCallback(self: *Custom, comptime callback_name: [:0]const u8, args: anytype, frame: *Frame) void {
    if (self._definition == null or self._upgrade_failed) {
        return;
    }

    if (comptime builtin.optimize == .debug) {
        std.debug.assert(frame.realmState() != .dead);
    }

    frame.js.execution.validateJsEntry(.allow_draining, .custom_element) catch {
        RealmLifecycleKernel.traceCeCallback("ce.callback.drop_stale", frame._frame_id, frame.realmEpoch(), frame.realmState());
        return;
    };

    if (comptime std.mem.eql(u8, callback_name, "connectedCallback")) {
        RealmLifecycleKernel.traceCeCallback("ce.callback.connected", frame._frame_id, frame.realmEpoch(), frame.realmState());
    } else if (comptime std.mem.eql(u8, callback_name, "disconnectedCallback")) {
        RealmLifecycleKernel.traceCeCallback("ce.callback.disconnected", frame._frame_id, frame.realmEpoch(), frame.realmState());
    }

    var ls: js.Local.Scope = undefined;
    frame.js.localScope(&ls);
    defer ls.deinit();

    const js_val = ls.local.zigValueToJs(self, .{}) catch return;
    invokeJsCallback(js_val.toObject(), callback_name, args, &ls.local);
}

fn invokeJsCallback(element: js.Object, comptime callback_name: [:0]const u8, args: anytype, local: *const js.Local) void {
    const callback = (element.getFunction(callback_name) catch return) orelse return;

    // Custom-element reactions report exceptions to the incumbent realm. The
    // reaction itself is not allowed to turn a DOM mutation into a native
    // error, so keep the callback contained while preserving its exception
    // object for Window's normal error-event reporting path.
    var try_catch: js.TryCatch = undefined;
    try_catch.init(local);
    var try_catch_active = true;
    defer if (try_catch_active) try_catch.deinit();

    callback.callWithThisRethrow(void, element, args) catch |err| {
        if (err != error.JsException) {
            log.warn(.js, "custom element callback", .{ .name = callback_name, .err = err });
            return;
        }
        const caught = try_catch.caughtOrError(local.call_arena, err);
        const ex = caught.exception_value orelse try_catch.exceptionValue() orelse return;
        try_catch.deinit();
        try_catch_active = false;
        local.ctx.pending_callback_exception = false;
        EventManagerBase.reportCallbackException(local, local.ctx, ex, caught);
    };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Custom);

    pub const Meta = struct {
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
};
