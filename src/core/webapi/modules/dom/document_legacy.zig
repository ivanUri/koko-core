// Members of Document that HTML keeps for compatibility.
// https://html.spec.whatwg.org/multipage/obsolete.html#other-elements,-attributes-and-apis

const std = @import("std");

const Frame = @import("../../../browser/Frame.zig");
const datetime = @import("../../../../support/datetime.zig");
const String = @import("../../../../support/string.zig").String;
const Document = @import("Document.zig");
const Element = @import("Element.zig");

/// A Document color attribute that reflects an attribute of the body element.
/// Without a body element it reads as "" and ignores writes.
pub fn BodyColor(comptime attribute: []const u8) type {
    return struct {
        pub fn get(document: *Document) []const u8 {
            const body = bodyElement(document) orelse return "";
            return body.getAttributeSafe(comptime .wrap(attribute)) orelse "";
        }

        pub fn set(document: *Document, value: []const u8, frame: *Frame) !void {
            const body = bodyElement(document) orelse return;
            try body.setAttributeSafe(comptime .wrap(attribute), String.wrap(value), document._frame orelse frame);
        }
    };
}

fn bodyElement(document: *Document) ?*Element {
    const body = document.getBody() orelse return null;
    if (body.is(Element.Html.Body) == null) return null;
    return body;
}

/// "MM/DD/YYYY hh:mm:ss" of the response's Last-Modified, else of now. Koko
/// reports it in UTC.
pub fn getLastModified(document: *Document, frame: *Frame) ![]const u8 {
    const source = if (document._frame) |f| f.last_modified else null;
    const value = source orelse datetime.DateTime.now();
    const date = value.date();
    const time = value.time();
    return std.fmt.allocPrint(frame.call_arena, "{d:0>2}/{d:0>2}/{d:0>4} {d:0>2}:{d:0>2}:{d:0>2}", .{
        date.month,
        date.day,
        @as(u16, @intCast(date.year)),
        time.hour,
        time.min,
        time.sec,
    });
}

pub fn getDesignMode(document: *const Document) []const u8 {
    return if (document._design_mode) "on" else "off";
}

/// Koko has no editing UI; the flag is only observable to script.
pub fn setDesignMode(document: *Document, value: []const u8) void {
    if (std.ascii.eqlIgnoreCase(value, "on")) {
        document._design_mode = true;
    } else if (std.ascii.eqlIgnoreCase(value, "off")) {
        document._design_mode = false;
    }
}

/// The root element of an SVG document.
pub fn getRootElement(document: *Document) ?*Element {
    const root = document.getDocumentElement() orelse return null;
    if (root._namespace != .svg) return null;
    if (!std.mem.eql(u8, root.getLocalName(), "svg")) return null;
    return root;
}

/// `clear`, `captureEvents` and `releaseEvents` are specified to do nothing.
pub fn noop(_: *Document) void {}

/// No editing commands are supported, so every command query is negative.
pub fn commandUnsupported(_: *Document, _: []const u8) bool {
    return false;
}

pub fn execCommand(_: *Document, _: []const u8, _: ?bool, _: ?[]const u8) bool {
    return false;
}

pub fn queryCommandValue(_: *Document, _: []const u8) []const u8 {
    return "";
}
