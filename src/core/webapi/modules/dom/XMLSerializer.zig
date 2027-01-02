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
const js = @import("../../../js/js.zig");

const Frame = @import("../../../browser/Frame.zig");
const Node = @import("Node.zig");
const Element = @import("Element.zig");

const XMLSerializer = @This();

// Padding to avoid zero-size struct, which causes identity_map pointer collisions.
_pad: bool = false,

pub fn init() XMLSerializer {
    return .{};
}

pub fn serializeToString(self: *const XMLSerializer, node: *Node, frame: *Frame) ![]const u8 {
    _ = self;
    var buf = std.Io.Writer.Allocating.init(frame.call_arena);
    try write(node, null, &buf.writer, frame);
    return buf.written();
}

/// XML serialization, which differs from the HTML dump: every element is
/// closed and namespaces are declared where they change.
fn write(node: *Node, inherited: ?[]const u8, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    switch (node._type) {
        .document, .document_fragment => try writeChildren(node, inherited, writer, frame),
        .document_type => |doctype| {
            try writer.print("<!DOCTYPE {s}", .{doctype.getName()});
            const public_id = externalId(doctype.getPublicId());
            const system_id = externalId(doctype.getSystemId());
            if (public_id.len != 0) {
                try writer.print(" PUBLIC \"{s}\"", .{public_id});
                if (system_id.len != 0) try writer.print(" \"{s}\"", .{system_id});
            } else if (system_id.len != 0) {
                try writer.print(" SYSTEM \"{s}\"", .{system_id});
            }
            try writer.writeByte('>');
        },
        .cdata => |cdata| {
            const data = cdata.getData().str();
            if (node.is(Node.CData.Comment)) |_| {
                try writer.print("<!--{s}-->", .{data});
            } else if (node.is(Node.CData.ProcessingInstruction)) |pi| {
                try writer.print("<?{s} {s}?>", .{ pi._target, data });
            } else if (cdata._type == .cdata_section) {
                try writer.print("<![CDATA[{s}]]>", .{data});
            } else {
                try writeText(data, false, writer);
            }
        },
        .element => |element| try writeElement(element, inherited, writer, frame),
        .attribute => {},
    }
}

fn writeChildren(node: *Node, inherited: ?[]const u8, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    var it = node.childrenIterator();
    while (it.next()) |child| try write(child, inherited, writer, frame);
}

fn writeElement(element: *Element, inherited: ?[]const u8, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    const name = element.getTagNameDump();
    const namespace = element.getNamespaceUri(frame);
    const colon = std.mem.indexOfScalar(u8, name, ':');
    try writer.writeByte('<');
    try writer.writeAll(name);

    var child_default = inherited;
    if (colon) |at| {
        if (namespace) |uri| {
            if (!prefixInScope(element, name[0..at], uri, frame)) {
                try writer.print(" xmlns:{s}=\"", .{name[0..at]});
                try writeText(uri, true, writer);
                try writer.writeByte('"');
            }
        }
    } else {
        child_default = namespace;
        const changed = !std.mem.eql(u8, namespace orelse "", inherited orelse "");
        if (changed and element.getAttributeSafe(comptime .wrap("xmlns")) == null) {
            try writer.writeAll(" xmlns=\"");
            try writeText(namespace orelse "", true, writer);
            try writer.writeByte('"');
        }
    }

    var attributes = element.attributeIterator();
    while (attributes.next()) |attribute| {
        try writer.print(" {s}=\"", .{attribute._name.str()});
        try writeText(attribute._value.str(), true, writer);
        try writer.writeByte('"');
    }

    const node = element.asNode();
    const content = if (element.is(Element.Html.Template)) |template| template.getContent().asNode() else node;
    if (content.firstChild() == null) {
        if (element._namespace != .html) return writer.writeAll("/>");
        if (isHtmlVoid(name)) return writer.writeAll(" />");
    }
    try writer.writeByte('>');
    try writeChildren(content, child_default, writer, frame);
    try writer.print("</{s}>", .{name});
}

/// Whether an ancestor already binds `prefix` to `uri`.
fn prefixInScope(element: *Element, prefix: []const u8, uri: []const u8, frame: *Frame) bool {
    var current = element.asNode().parentNode();
    while (current) |node| : (current = node.parentNode()) {
        const parent = node.is(Element) orelse break;
        const name = parent.getTagNameDump();
        if (std.mem.startsWith(u8, name, prefix) and name.len > prefix.len and name[prefix.len] == ':') {
            return std.mem.eql(u8, parent.getNamespaceUri(frame) orelse "", uri);
        }
    }
    return false;
}

fn isHtmlVoid(name: []const u8) bool {
    const voids = std.StaticStringMap(void).initComptime(.{
        .{"area"},  .{"base"}, .{"br"},   .{"col"},    .{"embed"}, .{"hr"},  .{"img"},
        .{"input"}, .{"link"}, .{"meta"}, .{"source"}, .{"track"}, .{"wbr"},
    });
    return voids.has(name);
}

fn externalId(value: []const u8) []const u8 {
    return if (std.mem.eql(u8, value, "null")) "" else value;
}

fn writeText(data: []const u8, in_attribute: bool, writer: *std.Io.Writer) error{WriteFailed}!void {
    for (data) |byte| {
        switch (byte) {
            '&' => try writer.writeAll("&amp;"),
            '<' => try writer.writeAll("&lt;"),
            '>' => try writer.writeAll("&gt;"),
            '"' => try writer.writeAll(if (in_attribute) "&quot;" else "\""),
            '\t', '\n', '\r' => if (in_attribute) try writer.print("&#{d};", .{byte}) else try writer.writeByte(byte),
            else => try writer.writeByte(byte),
        }
    }
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(XMLSerializer);

    pub const Meta = struct {
        pub const name = "XMLSerializer";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };

    pub const constructor = bridge.constructor(XMLSerializer.init, .{});
    pub const serializeToString = bridge.function(XMLSerializer.serializeToString, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: XMLSerializer" {
    try testing.htmlRunner("xmlserializer.html", .{});
}
