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
const String = @import("../../../../../support/string.zig").String;
const Frame = @import("../../../../browser/Frame.zig");
const Window = @import("../../html/Window.zig");
const Document = @import("../../dom/Document.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const IFrame = @This();
_proto: *HtmlElement,
_src: []const u8 = "",
_src_present: bool = false,
_srcdoc: []const u8 = "",
/// Presence is distinct from the reflected empty string.  `srcdoc=""` is an
/// active inline navigation and must not be treated like a missing attribute.
_srcdoc_present: bool = false,
_executed: bool = false,
/// Attribute restoration is deliberately re-entrant safe.  Attribute hooks
/// run after the DOM mutation has committed, so a synchronous navigation
/// failure must restore the previous content attribute without starting a
/// second navigation.
_restoring_navigation_attribute: bool = false,
/// Prevents Build.complete from recursively re-entering the iframe callback
/// while repairing parser-late attributes or a detached/reinserted context.
_reconciling_navigation: bool = false,
/// Same-turn `load` already dispatched during inline about:blank navigation.
_sync_onload_dispatched: bool = false,
/// Queued for flush at appendChild return (Fingerprint yb onload timing).
_sync_load_queued: bool = false,
_window: ?*Window = null,
_permissions_policy: ?*PermissionsPolicy = null,

pub fn asElement(self: *IFrame) *Element {
    return self._proto._proto;
}
pub fn asNode(self: *IFrame) *Node {
    return self.asElement().asNode();
}

fn inlineChildUrl(url: []const u8) bool {
    return std.mem.eql(u8, url, "about:blank") or
        std.mem.eql(u8, url, "about:srcdoc") or
        std.mem.startsWith(u8, url, "blob:");
}

fn inlineChildReadyForAccess(child: *Frame) bool {
    if (child.realmReadyForExternalObservers()) return true;
    // about:blank / srcdoc / blob navigations finish inline during appendChild.
    // Fingerprint yb() reads contentWindow.document.readyState on the same turn
    // as appendChild returns — publish as soon as the blank document exists.
    if (!inlineChildUrl(child.url)) return false;
    if (child.document._ready_state == .complete) return true;
    if (child._parse_state == .complete and std.mem.eql(u8, child.document.getReadyState(), "complete")) {
        return true;
    }
    return false;
}

pub fn getContentWindow(self: *const IFrame, frame: *Frame) ?Window.Access {
    const frame_window = self._window orelse return null;
    // HTML exposes the nested browsing context's WindowProxy as soon as that
    // context exists. It does not wait for the child Document to finish
    // loading; cross-origin callers still receive the restricted WindowProxy.
    // DOM access to the iframe element is mediated by its owning document.
    const accessor = frame;
    return Window.Access.init(accessor.window, frame_window);
}

pub fn getContentDocument(self: *const IFrame, frame: *Frame) ?*Document {
    const window = self._window orelse return null;
    if (!inlineChildReadyForAccess(window._frame)) return null;
    // Cross-origin / distinct-opaque browsing contexts: contentDocument null.
    // Same-origin about:blank children share the parent Origin* pointer.
    const accessor = frame;
    if (accessor.js.origin != window._frame.js.origin) return null;
    return window._document;
}

pub fn getSVGDocument(self: *const IFrame, frame: *Frame) ?*Document {
    // Do not bypass the existing readiness and same-origin checks.
    const document = self.getContentDocument(frame) orelse return null;
    const root = document.getDocumentElement() orelse return null;
    if (root._namespace != .svg or !std.mem.eql(u8, root.getLocalName(), "svg")) return null;
    return document;
}

pub fn getSrc(self: *IFrame, frame: *Frame) ![:0]const u8 {
    // `src` is a reflected content attribute. Frameworks commonly update it
    // through Element.setAttribute(), which does not pass through the IDL
    // setter and therefore cannot keep an element-local cache authoritative.
    const src = self.asElement().getAttributeSafe(comptime .wrap("src")) orelse "";
    if (src.len == 0) return "";
    return self.asNode().resolveURL(src, frame, .{});
}

pub fn setSrc(self: *IFrame, src: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("src"), .wrap(src), frame);
}

pub fn navigationAttributeChanged(self: *IFrame, name: []const u8, frame: *Frame) !void {
    if (!std.mem.eql(u8, name, "src") and !std.mem.eql(u8, name, "srcdoc")) return;
    if (self._restoring_navigation_attribute) return;

    const element = self.asElement();
    const previous_src = self._src;
    const previous_src_present = self._src_present;
    const previous_srcdoc = self._srcdoc;
    const previous_srcdoc_present = self._srcdoc_present;
    const previous_executed = self._executed;

    const src = element.getAttributeSafe(comptime .wrap("src"));
    const srcdoc = element.getAttributeSafe(comptime .wrap("srcdoc"));
    self._src = src orelse "";
    self._src_present = src != null;
    self._srcdoc = srcdoc orelse "";
    self._srcdoc_present = srcdoc != null;
    if (!self.asNode().isConnected()) return;

    // A present srcdoc attribute wins over src, including the empty string.
    // For a src mutation there is therefore no navigation to schedule here;
    // the current srcdoc document remains authoritative.
    if (std.mem.eql(u8, name, "src") and self._srcdoc_present) return;

    self._executed = false;
    frame.iframeAddedCallback(self) catch |err| {
        // Attribute mutation has already reached the DOM by the time this
        // hook runs. Restore both the local transaction state and the content
        // attribute when the synchronous navigation setup fails. The guard
        // prevents the compensating mutation from recursively navigating.
        self._src = previous_src;
        self._src_present = previous_src_present;
        self._srcdoc = previous_srcdoc;
        self._srcdoc_present = previous_srcdoc_present;
        self._executed = previous_executed;
        const previous_attribute: ?[]const u8 = if (std.mem.eql(u8, name, "srcdoc"))
            if (previous_srcdoc_present) previous_srcdoc else null
        else if (previous_src_present) previous_src else null;
        self.restoreNavigationAttribute(name, previous_attribute, frame) catch {
            // If allocation fails while applying the compensating mutation,
            // keep the cache aligned with the attribute that actually won.
            const current_src = element.getAttributeSafe(comptime .wrap("src"));
            const current_srcdoc = element.getAttributeSafe(comptime .wrap("srcdoc"));
            self._src = current_src orelse "";
            self._src_present = current_src != null;
            self._srcdoc = current_srcdoc orelse "";
            self._srcdoc_present = current_srcdoc != null;
            self._executed = false;
        };
        return err;
    };
}

fn restoreNavigationAttribute(self: *IFrame, name: []const u8, value: ?[]const u8, frame: *Frame) anyerror!void {
    self._restoring_navigation_attribute = true;
    defer self._restoring_navigation_attribute = false;

    const element = self.asElement();
    if (value) |restored| {
        try element.setAttributeSafe(.wrap(name), .wrap(restored), frame);
    } else {
        try element.removeAttribute(.wrap(name), frame);
    }
}

pub fn getName(self: *IFrame) []const u8 {
    return self.asElement().getAttributeSafe(comptime .wrap("name")) orelse "";
}

pub fn setName(self: *IFrame, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("name"), .wrap(value), frame);
}

pub fn getSandboxList(self: *IFrame, frame: *Frame) !*@import("../../collections/collections.zig").DOMTokenList {
    return self.asElement().getSandboxList(frame);
}

pub fn getSrcdoc(self: *IFrame) []const u8 {
    return self.asElement().getAttributeSafe(comptime .wrap("srcdoc")) orelse "";
}

pub fn setSrcdoc(self: *IFrame, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("srcdoc"), .wrap(value), frame);
}

pub fn getPermissionsPolicy(self: *IFrame, frame: *Frame) !*PermissionsPolicy {
    if (self._permissions_policy) |policy| return policy;
    const policy = try self.asNode().ownerFrame(frame)._factory.create(PermissionsPolicy{ ._iframe = self });
    self._permissions_policy = policy;
    return policy;
}

const PermissionsPolicy = @import("../../permissions/PermissionsPolicy.zig");
const AttributeReflection = @import("AttributeReflection.zig");
const WidthReflection = AttributeReflection.String(IFrame, "width");
const HeightReflection = AttributeReflection.String(IFrame, "height");
const LoadingReflection = AttributeReflection.Enumerated(IFrame, "loading", &.{ "lazy", "eager" }, "eager");

pub const JsApi = struct {
    pub const connectionAllowlist = bridge.accessor(AttributeReflection.String(IFrame, "connectionallowlist").get, AttributeReflection.String(IFrame, "connectionallowlist").set, .{});
    pub const credentialless = bridge.accessor(AttributeReflection.Boolean(IFrame, "credentialless").get, AttributeReflection.Boolean(IFrame, "credentialless").set, .{});
    pub const csp = bridge.accessor(AttributeReflection.String(IFrame, "csp").get, AttributeReflection.String(IFrame, "csp").set, .{});
    pub const privateToken = bridge.accessor(AttributeReflection.String(IFrame, "privatetoken").get, AttributeReflection.String(IFrame, "privatetoken").set, .{});
    pub const allow = bridge.accessor(AttributeReflection.String(IFrame, "allow").get, AttributeReflection.String(IFrame, "allow").set, .{});
    pub const allowFullscreen = bridge.accessor(AttributeReflection.Boolean(IFrame, "allowfullscreen").get, AttributeReflection.Boolean(IFrame, "allowfullscreen").set, .{});
    pub const longDesc = bridge.accessor(AttributeReflection.Url(IFrame, "longdesc").get, AttributeReflection.Url(IFrame, "longdesc").set, .{});
    pub const getSVGDocument = bridge.function(IFrame.getSVGDocument, .{});
    pub const @"align" = bridge.accessor(AttributeReflection.String(IFrame, "align").get, AttributeReflection.String(IFrame, "align").set, .{});
    pub const scrolling = bridge.accessor(AttributeReflection.String(IFrame, "scrolling").get, AttributeReflection.String(IFrame, "scrolling").set, .{});
    pub const frameBorder = bridge.accessor(AttributeReflection.String(IFrame, "frameborder").get, AttributeReflection.String(IFrame, "frameborder").set, .{});
    pub const marginHeight = bridge.accessor(AttributeReflection.LegacyNullString(IFrame, "marginheight").get, AttributeReflection.LegacyNullString(IFrame, "marginheight").set, .{});
    pub const marginWidth = bridge.accessor(AttributeReflection.LegacyNullString(IFrame, "marginwidth").get, AttributeReflection.LegacyNullString(IFrame, "marginwidth").set, .{});
    pub const referrerPolicy = bridge.accessor(AttributeReflection.ReferrerPolicy(IFrame).get, AttributeReflection.ReferrerPolicy(IFrame).set, .{});
    pub const bridge = js.Bridge(IFrame);

    pub const Meta = struct {
        pub const name = "HTMLIFrameElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const width = bridge.accessor(WidthReflection.get, WidthReflection.set, .{});
    pub const height = bridge.accessor(HeightReflection.get, HeightReflection.set, .{});
    pub const loading = bridge.accessor(LoadingReflection.get, LoadingReflection.set, .{});

    pub const src = bridge.accessor(IFrame.getSrc, IFrame.setSrc, .{});
    pub const srcdoc = bridge.accessor(IFrame.getSrcdoc, IFrame.setSrcdoc, .{});
    pub const name = bridge.accessor(IFrame.getName, IFrame.setName, .{});
    pub const contentWindow = bridge.accessor(IFrame.getContentWindow, null, .{});
    pub const contentDocument = bridge.accessor(IFrame.getContentDocument, null, .{ .null_as_undefined = false });
    pub const sandbox = bridge.accessor(IFrame.getSandboxList, setSandbox, .{});
    pub const permissionsPolicy = bridge.accessor(IFrame.getPermissionsPolicy, null, .{});
    fn setSandbox(self: *IFrame, value: String, frame: *Frame) !void {
        try (try self.getSandboxList(frame)).setValue(value, frame);
    }
};

pub const Build = struct {
    // Keep the parser/reinsert reconciliation boundary explicit.  This method
    // can call back into Frame.iframeAddedCallback, whose inferred error set
    // would otherwise depend on this method again and form a compile-time
    // error-set cycle.
    pub fn complete(node: *Node, frame: *Frame) anyerror!void {
        const self = node.as(IFrame);
        const element = self.asElement();
        const src = element.getAttributeSafe(comptime .wrap("src"));
        self._src = src orelse "";
        self._src_present = src != null;
        const srcdoc = element.getAttributeSafe(comptime .wrap("srcdoc"));
        self._srcdoc = srcdoc orelse "";
        self._srcdoc_present = srcdoc != null;

        if (self._reconciling_navigation or
            !self._executed or
            !self.asNode().isConnected()) return;

        const child = self._window orelse {
            // Removing an iframe detaches its browsing context immediately,
            // but the element can be inserted again later. Re-enter the
            // normal add path so a fresh context is created instead of
            // treating the stale `_executed` bit as an already-live child.
            self._executed = false;
            self._reconciling_navigation = true;
            defer self._reconciling_navigation = false;
            return frame.iframeAddedCallback(self);
        };

        if (srcdoc != null and std.mem.eql(u8, child._frame.url, "about:blank")) {
            // Parser attribute binding can lag nodeComplete. The parser
            // reconciliation path calls Build.complete but deliberately does
            // not navigate a present srcdoc itself. Reuse the normal callback
            // so empty srcdoc and srcdoc precedence follow one transaction.
            self._reconciling_navigation = true;
            defer self._reconciling_navigation = false;
            return frame.iframeAddedCallback(self);
        }
    }
};

test "IFrame: permissionsPolicy reflects the container policy" {
    try @import("../../../../../testing/testing.zig").htmlRunner("regression/iframe_permissions_policy.html", .{});
}
