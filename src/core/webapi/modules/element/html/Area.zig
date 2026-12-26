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

//! HTMLAreaElement — HTMLHyperlinkElementUtils (same model as HTMLAnchorElement).

const std = @import("std");
const Reflection = @import("AttributeReflection.zig");
const js = @import("../../../../js/js.zig");
const String = @import("../../../../../support/string.zig").String;
const Frame = @import("../../../../browser/Frame.zig");

const URL = @import("../../../../browser/URL.zig");
const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");

const Area = @This();

_proto: *HtmlElement,

pub fn asElement(self: *Area) *Element {
    return self._proto._proto;
}
pub fn asConstElement(self: *const Area) *const Element {
    return self._proto._proto;
}
pub fn asNode(self: *Area) *Node {
    return self.asElement().asNode();
}

pub fn getHref(self: *Area, frame: *Frame) ![]const u8 {
    const href = self.asElement().getAttributeSafe(comptime .wrap("href")) orelse return "";
    if (href.len == 0) return "";
    return self.asNode().resolveURL(href, frame, .{});
}

pub fn setHref(self: *Area, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("href"), .wrap(value), frame);
}

pub fn getTarget(self: *Area) []const u8 {
    return self.asElement().getAttributeSafe(comptime .wrap("target")) orelse "";
}

pub fn setTarget(self: *Area, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("target"), .wrap(value), frame);
}

pub fn getOrigin(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return (try URL.getOrigin(frame.call_arena, href)) orelse "null";
}

pub fn getHost(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    const host = URL.getHost(href);
    const protocol = URL.getProtocol(href);
    const port = URL.getPort(href);
    if (port.len > 0) {
        if ((std.mem.eql(u8, protocol, "https:") and std.mem.eql(u8, port, "443")) or
            (std.mem.eql(u8, protocol, "http:") and std.mem.eql(u8, port, "80")))
        {
            return URL.getHostname(href);
        }
    }
    return host;
}

pub fn setHost(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setHost(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getHostname(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getHostname(href);
}

pub fn setHostname(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setHostname(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getPort(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    const port = URL.getPort(href);
    const protocol = URL.getProtocol(href);
    if (port.len > 0) {
        if ((std.mem.eql(u8, protocol, "https:") and std.mem.eql(u8, port, "443")) or
            (std.mem.eql(u8, protocol, "http:") and std.mem.eql(u8, port, "80")))
        {
            return "";
        }
    }
    return port;
}

pub fn setPort(self: *Area, value: ?[]const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setPort(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getSearch(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getSearch(href);
}

pub fn setSearch(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setSearch(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getHash(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getHash(href);
}

pub fn setHash(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setHash(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getPathname(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getPathname(href);
}

pub fn setPathname(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setPathname(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getProtocol(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getProtocol(href);
}

pub fn setProtocol(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setProtocol(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getUsername(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getUsername(href);
}

pub fn setUsername(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setUsername(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getPassword(self: *Area, frame: *Frame) ![]const u8 {
    const href = try getResolvedHref(self, frame) orelse return "";
    return URL.getPassword(href);
}

pub fn setPassword(self: *Area, value: []const u8, frame: *Frame) !void {
    const href = try getResolvedHref(self, frame) orelse return;
    const new_href = try URL.setPassword(href, value, frame.call_arena);
    try setHref(self, new_href, frame);
}

pub fn getRel(self: *Area) []const u8 {
    return self.asConstElement().getAttributeSafe(comptime .wrap("rel")) orelse "";
}

pub fn setRel(self: *Area, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("rel"), .wrap(value), frame);
}

fn getResolvedHref(self: *Area, frame: *Frame) !?[:0]const u8 {
    const href = self.asElement().getAttributeSafe(comptime .wrap("href")) orelse return null;
    if (href.len == 0) return null;
    return try self.asNode().resolveURL(href, frame, .{});
}

const AttributeReflection = @import("AttributeReflection.zig");

pub const JsApi = struct {
    // BEGIN GENERATED WEBIDL BINDINGS
    pub const alt = bridge.accessor(AttributeReflection.String(Area, "alt").get, AttributeReflection.String(Area, "alt").set, .{});
    pub const coords = bridge.accessor(AttributeReflection.String(Area, "coords").get, AttributeReflection.String(Area, "coords").set, .{});
    pub const shape = bridge.accessor(AttributeReflection.String(Area, "shape").get, AttributeReflection.String(Area, "shape").set, .{});
    pub const download = bridge.accessor(AttributeReflection.String(Area, "download").get, AttributeReflection.String(Area, "download").set, .{});
    pub const noHref = bridge.accessor(AttributeReflection.Boolean(Area, "nohref").get, AttributeReflection.Boolean(Area, "nohref").set, .{});
    // END GENERATED WEBIDL BINDINGS
    pub const bridge = js.Bridge(Area);

    pub const Meta = struct {
        pub const name = "HTMLAreaElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const href = bridge.accessor(Area.getHref, Area.setHref, .{});
    pub const target = bridge.accessor(Area.getTarget, Area.setTarget, .{});
    pub const origin = bridge.accessor(Area.getOrigin, null, .{});
    pub const protocol = bridge.accessor(Area.getProtocol, Area.setProtocol, .{});
    pub const username = bridge.accessor(Area.getUsername, Area.setUsername, .{});
    pub const password = bridge.accessor(Area.getPassword, Area.setPassword, .{});
    pub const host = bridge.accessor(Area.getHost, Area.setHost, .{});
    pub const hostname = bridge.accessor(Area.getHostname, Area.setHostname, .{});
    pub const port = bridge.accessor(Area.getPort, Area.setPort, .{});
    pub const pathname = bridge.accessor(Area.getPathname, Area.setPathname, .{});
    pub const search = bridge.accessor(Area.getSearch, Area.setSearch, .{});
    pub const hash = bridge.accessor(Area.getHash, Area.setHash, .{});
    pub const rel = bridge.accessor(Area.getRel, Area.setRel, .{});
    pub const relList = bridge.accessor(_getRelList, _setRelList, .{ .null_as_undefined = true });
    fn _setRelList(self: *Area, value: String, frame: *Frame) !void {
        const list = try _getRelList(self, frame) orelse return;
        try list.setValue(value, frame);
    }
    pub const toString = bridge.function(Area.getHref, .{});

    fn _getRelList(self: *Area, frame: *Frame) !?*@import("../../collections/collections.zig").DOMTokenList {
        const element = self.asElement();
        if (element._namespace != .html) {
            return null;
        }
        return element.getRelList(frame);
    }

    // Generated by compatibility/bindings/fill.mjs from the pinned WebIDL.
    pub const hreflang = bridge.accessor(Reflection.String(Area, "hreflang").get, Reflection.String(Area, "hreflang").set, .{});
    pub const ping = bridge.accessor(Reflection.String(Area, "ping").get, Reflection.String(Area, "ping").set, .{});
    pub const @"type" = bridge.accessor(Reflection.String(Area, "type").get, Reflection.String(Area, "type").set, .{});
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: generated HTML reflection bindings" {
    try testing.htmlRunner("regression/generated_html_reflection.html", .{});
}
