// `setHTMLUnsafe`, `getHTML` and `parseHTMLUnsafe`, including declarative
// shadow roots. https://html.spec.whatwg.org/multipage/dynamic-markup-insertion.html
//
// The document parser attaches declarative shadow roots itself. The fragment
// parser does not, so the unsafe setters parse into a detached tree and convert
// qualifying `<template shadowrootmode>` elements before the nodes reach their
// destination.

const std = @import("std");

const Frame = @import("../../../browser/Frame.zig");
const dump = @import("../../../browser/dump.zig");
const Node = @import("Node.zig");
const Element = @import("Element.zig");
const ShadowRoot = @import("ShadowRoot.zig");
const DocumentFragment = @import("DocumentFragment.zig");

pub const GetOptions = struct {
    serializableShadowRoots: bool = false,
    shadowRoots: []const *ShadowRoot = &.{},
};

/// Replace the children of `target` with the parsed markup.
pub fn setHTML(target: *Node, html: []const u8, frame: *Frame) !void {
    const owner = target.ownerFrame(frame);
    const fragment = (try DocumentFragment.init(owner)).asNode();
    if (html.len > 0) {
        const context = if (target.is(ShadowRoot)) |root|
            root._host
        else if (target.is(Node.Element.Html.Template)) |template|
            template.asElement()
        else
            target.is(Node.Element);
        try owner.parseHtmlAsChildrenInContext(fragment, html, context);
        try convertShadowTemplates(fragment, owner);
    }
    try target.replaceChildren(&.{.{ .node = fragment }}, owner);
}

/// Attach a shadow root for every declarative template below `parent`.
pub fn convertShadowTemplates(parent: *Node, frame: *Frame) !void {
    var next = parent.firstChild();
    while (next) |child| {
        next = child.nextSibling();
        const element = child.is(Element) orelse continue;

        const template = element.is(Element.Html.Template) orelse {
            try convertShadowTemplates(child, frame);
            continue;
        };
        // Other template contents are inert.
        const mode = element.getAttributeSafe(.wrap("shadowrootmode")) orelse continue;
        if (!std.ascii.eqlIgnoreCase(mode, "open") and !std.ascii.eqlIgnoreCase(mode, "closed")) continue;
        const host = parent.is(Element) orelse continue;
        if (!canHostDeclaratively(host) or frame._element_shadow_roots.get(host) != null) continue;

        const shadow = try host.attachShadowWithOptions(
            if (std.ascii.eqlIgnoreCase(mode, "open")) "open" else "closed",
            element.getAttributeSafe(.wrap("shadowrootdelegatesfocus")) != null,
            "named",
            frame,
        );
        shadow._serializable = element.getAttributeSafe(.wrap("shadowrootserializable")) != null;

        try shadow.asNode().replaceChildren(&.{.{ .node = template.getContent().asNode() }}, frame);
        shadow._declarative = true;
        frame.removeNode(parent, child, .{ .will_be_reconnected = false });
        try convertShadowTemplates(shadow.asNode(), frame);
    }
}

pub fn canHostDeclaratively(element: *const Element) bool {
    const name = element.getTagNameDump();
    const builtins = [_][]const u8{
        "article", "aside", "blockquote", "body",   "div",  "footer", "h1", "h2",      "h3",
        "h4",      "h5",    "h6",         "header", "main", "nav",    "p",  "section", "span",
    };
    for (builtins) |candidate| {
        if (std.mem.eql(u8, name, candidate)) return true;
    }
    return std.mem.indexOfScalar(u8, name, '-') != null;
}

/// The markup of `node`'s children, with the requested shadow roots written as
/// declarative templates.
pub fn getHTML(node: *Node, options: ?GetOptions, frame: *Frame) ![]const u8 {
    const opts = options orelse GetOptions{};
    const dump_opts: dump.Opts = .{
        .shadow = .skip,
        .include_cssom_snapshot = false,
        .declarative_shadow = .{ .serializable = opts.serializableShadowRoots, .roots = opts.shadowRoots },
    };

    var buffer = std.Io.Writer.Allocating.init(frame.call_arena);
    if (node.is(Element)) |element| {
        try dump.declarativeShadowRoot(element, dump_opts, &buffer.writer, frame);
    }
    try dump.children(node, dump_opts, &buffer.writer, frame);
    return buffer.written();
}
