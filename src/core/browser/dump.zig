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
const Frame = @import("Frame.zig");
const Node = @import("../webapi/modules/dom/Node.zig");
const Slot = @import("../webapi/modules/element/html/Slot.zig");
const IFrame = @import("../webapi/modules/element/html/IFrame.zig");
const Style = @import("../webapi/modules/element/html/Style.zig");
const CSSStyleRule = @import("../webapi/modules/css/CSSStyleRule.zig");

const IS_DEBUG = @import("builtin").optimize == .debug;

pub const Opts = struct {
    with_base: bool = false,
    with_frames: bool = false,
    // A reopenable frame snapshot, rather than raw nested markup.
    frame_srcdoc: bool = false,
    // Internal per-document base for a serialized srcdoc. Never mutate DOM.
    snapshot_base: ?[]const u8 = null,
    // Export snapshots may materialize CSSOM rules into the document head so
    // standalone HTML keeps runtime-inserted styles. DOM outerHTML must leave
    // this disabled because it represents the live DOM, not an export.
    include_cssom_snapshot: bool = true,
    strip: Opts.Strip = .{},
    shadow: Opts.Shadow = .rendered,
    /// Shadow roots to write as `<template shadowrootmode>` (getHTML).
    declarative_shadow: ?DeclarativeShadow = null,

    pub const DeclarativeShadow = struct {
        serializable: bool,
        roots: []const *@import("../webapi/modules/dom/ShadowRoot.zig"),
    };

    pub const Strip = packed struct(u3) {
        js: bool = false,
        ui: bool = false,
        css: bool = false,
    };

    pub const Shadow = enum {
        // Skip shadow DOM entirely (innerHTML/outerHTML)
        skip,

        // Dump everything (like "view source")
        complete,

        // Resolve slot elements (like what actually gets rendered)
        rendered,
    };
};

pub fn root(doc: *Node.Document, opts: Opts, writer: *std.Io.Writer, frame: *Frame) !void {
    const previous_suppression = frame._suppress_dom_mutation_microtasks;
    frame._suppress_dom_mutation_microtasks = true;
    defer frame._suppress_dom_mutation_microtasks = previous_suppression;
    var export_opts = opts;
    if (doc.is(Node.Document.HTMLDocument) != null) {
        blk: {
            // Ideally we just render the doctype which is part of the document
            if (doc.asNode().firstChild()) |first| {
                if (first._type == .document_type) {
                    break :blk;
                }
            }
            // But if the doc has no child, or the first child isn't a doctype
            // well force it.
            try writer.writeAll("<!DOCTYPE html>");
        }

        // The export must not insert nodes into the live DOM. In particular,
        // repeated exports must not allocate wrappers or trigger observers.
        if (opts.with_base) export_opts.snapshot_base = frame.base();
    }

    return deep(doc.asNode(), export_opts, writer, frame);
}

pub fn deep(node: *Node, opts: Opts, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    return _deep(node, opts, false, writer, frame);
}

fn _deep(node: *Node, opts: Opts, comptime force_slot: bool, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    switch (node._type) {
        .cdata => |cd| {
            if (node.is(Node.CData.Comment)) |_| {
                try writer.writeAll("<!--");
                try writer.writeAll(cd.getData().str());
                try writer.writeAll("-->");
            } else if (node.is(Node.CData.ProcessingInstruction)) |pi| {
                try writer.writeAll("<?");
                try writer.writeAll(pi._target);
                try writer.writeAll(" ");
                try writer.writeAll(cd.getData().str());
                try writer.writeAll("?>");
            } else {
                if (shouldEscapeText(node._parent)) {
                    try writeEscapedText(cd.getData().str(), writer);
                } else {
                    try writer.writeAll(cd.getData().str());
                }
            }
        },
        .element => |el| {
            if (shouldStripElement(el, opts)) {
                return;
            }

            // When opts.shadow == .rendered, we normally skip any element with
            // a slot attribute. Only the "active" element will get rendered into
            // the <slot name="X">. However, the `deep` function is itself used
            // to render that "active" content, so when we're trying to render
            // it, we don't want to skip it.
            if ((comptime force_slot == false) and opts.shadow == .rendered) {
                if (el.getAttributeSafe(comptime .wrap("slot"))) |_| {
                    // Skip - will be rendered by the Slot if it's the active container
                    return;
                }
            }

            // A srcdoc snapshot is a real iframe document when reopened.
            // Keep the legacy with_frames representation for DOM consumers.
            if (opts.frame_srcdoc) {
                if (el.is(IFrame)) |iframe| {
                    if (iframe._window) |win| {
                        const doc = win._document;
                        if (doc._frame) |child_frame| {
                            return dumpFrameSrcdoc(el, doc, opts, writer, child_frame);
                        }
                    }
                }
            }

            try el.format(writer);
            try declarativeShadowRoot(el, opts, writer, frame);

            if (opts.snapshot_base) |base| {
                if (std.mem.eql(u8, el.getTagNameDump(), "head")) {
                    try writer.writeAll("<base href=\"");
                    try writeEscapedAttribute(base, writer);
                    try writer.writeAll("\">");
                }
            }

            if (opts.include_cssom_snapshot and !opts.strip.css and std.mem.eql(u8, el.getTagNameDump(), "head")) {
                try dumpDocumentStylesheetSnapshot(writer, frame);
            }

            // CSS-in-JS libraries commonly create an empty <style> node and
            // populate its sheet through CSSStyleSheet.insertRule(). CSSOM
            // mutations do not create DOM text nodes, so a plain DOM
            // serialization would emit an empty style element and the saved
            // page would lose its rendered layout. Materialize the live CSSOM
            // only into the snapshot stream; never mutate the source DOM.
            if (opts.include_cssom_snapshot and !opts.strip.css) {
                if (el.is(Style)) |style| {
                    if (try dumpCssomOnlyStyle(style, writer, frame)) {
                        return writer.writeAll("</style>");
                    }
                }
            }

            if (opts.shadow == .rendered) {
                if (el.is(Slot)) |slot| {
                    try dumpSlotContent(slot, opts, writer, frame);
                    return writer.writeAll("</slot>");
                }
            }
            if (opts.shadow != .skip) {
                if (frame._element_shadow_roots.get(el)) |shadow| {
                    try children(shadow.asNode(), opts, writer, frame);
                    // In rendered mode, light DOM is only shown through slots, not directly
                    if (opts.shadow == .rendered) {
                        // Skip rendering light DOM children
                        if (!isVoidElement(el)) {
                            try writer.writeAll("</");
                            try writer.writeAll(el.getTagNameDump());
                            try writer.writeByte('>');
                        }
                        return;
                    }
                }
            }

            if (opts.with_frames and el.is(IFrame) != null) {
                const iframe = el.as(IFrame);
                // Dump internals: bypass same-origin contentDocument gate.
                if (iframe._window) |win| {
                    const doc = win._document;
                    // A frame's document should always ahave a frame, but
                    // I'm not willing to crash a release build on that assertion.
                    if (comptime IS_DEBUG) {
                        std.debug.assert(doc._frame != null);
                    }
                    if (doc._frame) |f| {
                        try writer.writeByte('\n');
                        root(doc, opts, writer, f) catch return error.WriteFailed;
                        try writer.writeByte('\n');
                    }
                }
            } else {
                try children(node, opts, writer, frame);
            }

            if (!isVoidElement(el)) {
                try writer.writeAll("</");
                try writer.writeAll(el.getTagNameDump());
                try writer.writeByte('>');
            }
        },
        .document => try children(node, opts, writer, frame),
        .document_type => |dt| {
            try writer.writeAll("<!DOCTYPE ");
            try writer.writeAll(dt.getName());

            const public_id = dt.getPublicId();
            const system_id = dt.getSystemId();
            if (public_id.len != 0 and system_id.len != 0) {
                try writer.writeAll(" PUBLIC \"");
                try writeEscapedText(public_id, writer);
                try writer.writeAll("\" \"");
                try writeEscapedText(system_id, writer);
                try writer.writeByte('"');
            } else if (public_id.len != 0) {
                try writer.writeAll(" PUBLIC \"");
                try writeEscapedText(public_id, writer);
                try writer.writeByte('"');
            } else if (system_id.len != 0) {
                try writer.writeAll(" SYSTEM \"");
                try writeEscapedText(system_id, writer);
                try writer.writeByte('"');
            }
            try writer.writeAll(">\n");
        },
        .document_fragment => try children(node, opts, writer, frame),
        .attribute => {
            // Not called normally, but can be called via XMLSerializer.serializeToString
            // in which case it should return an empty string
            try writer.writeAll("");
        },
    }
}

// Serialize the loaded child document into an attribute, not fallback text.
// Escape at every nesting level; existing src/srcdoc must not override it.
// Use an opaque sandbox for captured documents: rehosting cross-origin HTML
// must not grant it the embedding page's origin, script or form privileges.
fn dumpFrameSrcdoc(el: *Node.Element, doc: *Node.Document, opts: Opts, writer: *std.Io.Writer, child_frame: *Frame) error{WriteFailed}!void {
    var buffer = std.Io.Writer.Allocating.init(child_frame._session.browser.allocator);
    defer buffer.deinit();
    var child_opts = opts;
    child_opts.with_base = false;
    child_opts.snapshot_base = child_frame.base();
    root(doc, child_opts, &buffer.writer, child_frame) catch return error.WriteFailed;

    try writer.writeAll("<iframe");
    var it = el.attributeIterator();
    while (it.next()) |attr| {
        const name = attr._name.str();
        if (std.ascii.eqlIgnoreCase(name, "src") or
            std.ascii.eqlIgnoreCase(name, "srcdoc") or
            std.ascii.eqlIgnoreCase(name, "sandbox")) continue;
        try writer.print(" {f}", .{attr});
    }
    try writer.writeAll(" sandbox=\"\" srcdoc=\"");
    try writeEscapedAttribute(buffer.written(), writer);
    try writer.writeAll("\"></iframe>");
}

fn writeEscapedAttribute(value: []const u8, writer: *std.Io.Writer) error{WriteFailed}!void {
    var remaining = value;
    while (std.mem.indexOfAnyPos(u8, remaining, 0, &.{ '&', '"', '<', '>', '\r' })) |offset| {
        try writer.writeAll(remaining[0..offset]);
        try writer.writeAll(switch (remaining[offset]) {
            '&' => "&amp;",
            '"' => "&quot;",
            '<' => "&lt;",
            '>' => "&gt;",
            '\r' => "&#13;",
            else => unreachable,
        });
        remaining = remaining[offset + 1 ..];
    }
    try writer.writeAll(remaining);
}

test "dump: srcdoc attribute escapes markup and nested entities" {
    var buffer = std.Io.Writer.Allocating.init(std.testing.allocator);
    defer buffer.deinit();
    try writeEscapedAttribute("<p title=\"a &amp; b\">x\r</p>", &buffer.writer);
    try std.testing.expectEqualStrings("&lt;p title=&quot;a &amp;amp; b&quot;&gt;x&#13;&lt;/p&gt;", buffer.written());
}

fn writeCssRuleSnapshot(rule: *@import("../webapi/modules/css/CSSRule.zig"), writer: *std.Io.Writer) error{WriteFailed}!bool {
    if (rule.is(CSSStyleRule)) |style_rule| {
        const props = style_rule._style orelse return false;
        writer.writeAll(style_rule._selector_text) catch return error.WriteFailed;
        writer.writeAll(" { ") catch return error.WriteFailed;
        props.asCSSStyleDeclaration().format(writer) catch return error.WriteFailed;
        writer.writeAll(" }\n") catch return error.WriteFailed;
        return true;
    }
    if (rule._raw_css_text) |raw| {
        writer.writeAll(raw) catch return error.WriteFailed;
        writer.writeByte('\n') catch return error.WriteFailed;
        return true;
    }
    return false;
}

fn dumpDocumentStylesheetSnapshot(writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    const sheets = frame.document._style_sheets orelse return;
    writer.writeAll("<style data-koko-cssom-snapshot=\"\">") catch return error.WriteFailed;
    for (sheets._sheets.items) |sheet| {
        if (sheet._disabled) continue;
        const rules = sheet._css_rules orelse continue;
        for (rules._rules.items) |rule| {
            _ = try writeCssRuleSnapshot(rule, writer);
        }
    }
    writer.writeAll("</style>") catch return error.WriteFailed;
}

fn dumpCssomOnlyStyle(style: *Style, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!bool {
    if (style.asNode().firstChild() != null) return false;
    var sheet = style._sheet;
    if (frame.document._style_sheets) |sheets| {
        for (sheets._sheets.items) |candidate| {
            if (candidate._owner_node != style.asElement()) continue;
            if (candidate._css_rules) |candidate_rules| {
                if (candidate_rules._rules.items.len > 0) {
                    sheet = candidate;
                    break;
                }
            }
            if (sheet == null) sheet = candidate;
        }
    }
    const resolved_sheet = sheet orelse return false;
    const rules = resolved_sheet._css_rules orelse return false;
    if (rules._rules.items.len == 0) return false;

    var wrote_rule = false;
    for (rules._rules.items) |rule| {
        if (try writeCssRuleSnapshot(rule, writer)) wrote_rule = true;
    }
    return wrote_rule;
}

/// Write `el`'s shadow root as a declarative template when `opts` asks for it.
pub fn declarativeShadowRoot(el: *Node.Element, opts: Opts, writer: *std.Io.Writer, frame: *Frame) error{WriteFailed}!void {
    const wanted = opts.declarative_shadow orelse return;
    const shadow = frame._element_shadow_roots.get(el) orelse return;
    const listed = for (wanted.roots) |candidate| {
        if (candidate == shadow) break true;
    } else false;
    if (!listed and !(wanted.serializable and shadow._serializable)) return;

    try writer.writeAll("<template shadowrootmode=\"");
    try writer.writeAll(shadow.getMode());
    try writer.writeByte('"');
    if (shadow._delegates_focus) try writer.writeAll(" shadowrootdelegatesfocus=\"\"");
    if (shadow._serializable) try writer.writeAll(" shadowrootserializable=\"\"");
    try writer.writeByte('>');
    try children(shadow.asNode(), opts, writer, frame);
    try writer.writeAll("</template>");
}

pub fn children(parent: *Node, opts: Opts, writer: *std.Io.Writer, frame: *Frame) !void {
    var it = parent.childrenIterator();
    while (it.next()) |child| {
        try deep(child, opts, writer, frame);
    }
}

pub fn toJSON(node: *Node, writer: *std.json.Stringify) !void {
    try writer.beginObject();

    try writer.objectField("type");
    switch (node.type) {
        .cdata => {
            try writer.write("cdata");
        },
        .document => {
            try writer.write("document");
        },
        .document_type => {
            try writer.write("document_type");
        },
        .element => |*el| {
            try writer.write("element");
            try writer.objectField("tag");
            try writer.write(el.tagName());

            try writer.objectField("attributes");
            try writer.beginObject();
            var it = el.attributeIterator();
            while (it.next()) |attr| {
                try writer.objectField(attr.name);
                try writer.write(attr.value);
            }
            try writer.endObject();
        },
    }

    try writer.objectField("children");
    try writer.beginArray();
    var it = node.childrenIterator();
    while (it.next()) |child| {
        try toJSON(child, writer);
    }
    try writer.endArray();
    try writer.endObject();
}

fn dumpSlotContent(slot: *Slot, opts: Opts, writer: *std.Io.Writer, frame: *Frame) !void {
    const assigned = slot.assignedNodes(null, frame) catch return;

    if (assigned.len > 0) {
        for (assigned) |assigned_node| {
            try _deep(assigned_node, opts, true, writer, frame);
        }
    } else {
        try children(slot.asNode(), opts, writer, frame);
    }
}

fn isVoidElement(el: *const Node.Element) bool {
    return switch (el._type) {
        .html => |html| switch (html._type) {
            .br, .hr, .img, .input, .link, .meta => true,
            else => false,
        },
        .svg => false,
    };
}

fn shouldStripElement(el: *const Node.Element, opts: Opts) bool {
    const tag_name = el.getTagNameDump();

    if (opts.strip.js) {
        if (std.mem.eql(u8, tag_name, "script")) return true;
        if (std.mem.eql(u8, tag_name, "noscript")) return true;

        if (std.mem.eql(u8, tag_name, "link")) {
            if (el.getAttributeSafe(comptime .wrap("as"))) |as| {
                if (std.mem.eql(u8, as, "script")) return true;
            }
            if (el.getAttributeSafe(comptime .wrap("rel"))) |rel| {
                if (std.mem.eql(u8, rel, "modulepreload") or std.mem.eql(u8, rel, "preload")) {
                    if (el.getAttributeSafe(comptime .wrap("as"))) |as| {
                        if (std.mem.eql(u8, as, "script")) return true;
                    }
                }
            }
        }
    }

    if (opts.strip.css or opts.strip.ui) {
        if (std.mem.eql(u8, tag_name, "style")) return true;

        if (std.mem.eql(u8, tag_name, "link")) {
            if (el.getAttributeSafe(comptime .wrap("rel"))) |rel| {
                if (std.mem.eql(u8, rel, "stylesheet")) return true;
            }
        }
    }

    if (opts.strip.ui) {
        if (std.mem.eql(u8, tag_name, "img")) return true;
        if (std.mem.eql(u8, tag_name, "picture")) return true;
        if (std.mem.eql(u8, tag_name, "video")) return true;
        if (std.mem.eql(u8, tag_name, "audio")) return true;
        if (std.mem.eql(u8, tag_name, "svg")) return true;
        if (std.mem.eql(u8, tag_name, "canvas")) return true;
        if (std.mem.eql(u8, tag_name, "iframe")) return true;
    }

    return false;
}

fn shouldEscapeText(node_: ?*Node) bool {
    const node = node_ orelse return true;
    if (node.is(Node.Element.Html.Script) != null) {
        return false;
    }
    // When scripting is enabled, <noscript> is a raw text element per the HTML spec
    // (https://html.spec.whatwg.org/multipage/parsing.html#serialising-html-fragments).
    // Its text content must not be HTML-escaped during serialization.
    if (node.is(Node.Element.Html.Generic)) |generic| {
        if (generic._tag == .noscript) return false;
    }
    return true;
}
fn writeEscapedText(text: []const u8, writer: *std.Io.Writer) !void {
    // Fast path: if no special characters, write directly
    const first_special = std.mem.indexOfAnyPos(u8, text, 0, &.{ '&', '<', '>', 194 }) orelse {
        return writer.writeAll(text);
    };

    try writer.writeAll(text[0..first_special]);
    var remaining = try writeEscapedByte(text, first_special, writer);

    while (std.mem.indexOfAnyPos(u8, remaining, 0, &.{ '&', '<', '>', 194 })) |offset| {
        try writer.writeAll(remaining[0..offset]);
        remaining = try writeEscapedByte(remaining, offset, writer);
    }

    if (remaining.len > 0) {
        try writer.writeAll(remaining);
    }
}

fn writeEscapedByte(input: []const u8, index: usize, writer: *std.Io.Writer) ![]const u8 {
    switch (input[index]) {
        '&' => try writer.writeAll("&amp;"),
        '<' => try writer.writeAll("&lt;"),
        '>' => try writer.writeAll("&gt;"),
        194 => {
            // non breaking space
            if (input.len > index + 1 and input[index + 1] == 160) {
                try writer.writeAll("&nbsp;");
                return input[index + 2 ..];
            }
            try writer.writeByte(194);
        },
        else => unreachable,
    }
    return input[index + 1 ..];
}

test "dump: srcdoc captures live nested frames without changing source DOM" {
    const testing = @import("../../testing/testing.zig");
    defer testing.reset();
    const frame = try testing.pageTest("hi.html", .{});
    defer frame._session.removePage();
    {
        var scope: @import("../js/js.zig").Local.Scope = undefined;
        frame.js.localScope(&scope);
        defer scope.deinit();
        try scope.local.eval(
            \\const host = document.createElement('iframe');
            \\host.id = 'snapshot-outer';
            \\host.src = 'about:blank';
            \\host.srcdoc = '<p id="snapshot-child">original</p>';
            \\document.body.appendChild(host);
        , "snapshot-fixture");
    }
    var runner = try frame._session.runner(.{});
    try runner.waitForScript("!!document.getElementById('snapshot-outer').contentDocument?.getElementById('snapshot-child')", 2000);
    {
        var scope: @import("../js/js.zig").Local.Scope = undefined;
        frame.js.localScope(&scope);
        defer scope.deinit();
        try scope.local.eval(
            \\const child = document.getElementById('snapshot-outer').contentDocument;
            \\child.getElementById('snapshot-child').textContent = 'runtime-child';
            \\const nested = child.createElement('iframe');
            \\nested.id = 'snapshot-nested';
            \\nested.srcdoc = '<p id="snapshot-leaf">nested-content</p>';
            \\child.body.appendChild(nested);
        , "snapshot-nested-fixture");
    }
    try runner.waitForScript("!!document.getElementById('snapshot-outer').contentDocument?.getElementById('snapshot-nested')?.contentDocument?.getElementById('snapshot-leaf')", 2000);

    var output = std.Io.Writer.Allocating.init(std.testing.allocator);
    defer output.deinit();
    try root(frame.document, .{ .frame_srcdoc = true, .strip = .{ .js = true }, .include_cssom_snapshot = false }, &output.writer, frame);
    const html = output.written();
    try std.testing.expect(std.mem.indexOf(u8, html, "sandbox=\"\" srcdoc=\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, html, "src=\"about:blank\"") == null);
    try std.testing.expect(std.mem.indexOf(u8, html, "runtime-child") != null);
    try std.testing.expect(std.mem.indexOf(u8, html, "id=&quot;snapshot-nested&quot;") != null);
    try std.testing.expect(std.mem.indexOf(u8, html, "id=&amp;quot;snapshot-leaf&amp;quot;") != null);
    try std.testing.expect(std.mem.indexOf(u8, html, "nested-content") != null);
    // The original runtime attributes and document remain untouched.
    try runner.waitForScript(
        \\(() => {
        \\  const h = document.getElementById('snapshot-outer');
        \\  return h.getAttribute('src') === 'about:blank' &&
        \\    h.getAttribute('srcdoc') === '<p id="snapshot-child">original</p>' &&
        \\    h.contentDocument.getElementById('snapshot-child').textContent === 'runtime-child' &&
        \\    !h.hasAttribute('sandbox');
        \\})()
    , 2000);
}

test "dump: repeated base export does not mutate the live document" {
    const testing = @import("../../testing/testing.zig");
    defer testing.reset();
    const frame = try testing.pageTest("hi.html", .{});
    defer frame._session.removePage();
    var before = std.Io.Writer.Allocating.init(std.testing.allocator);
    defer before.deinit();
    var first = std.Io.Writer.Allocating.init(std.testing.allocator);
    defer first.deinit();
    var second = std.Io.Writer.Allocating.init(std.testing.allocator);
    defer second.deinit();
    var after = std.Io.Writer.Allocating.init(std.testing.allocator);
    defer after.deinit();
    const plain: Opts = .{ .include_cssom_snapshot = false, .shadow = .skip };
    var with_base = plain;
    with_base.with_base = true;
    try root(frame.document, plain, &before.writer, frame);
    try root(frame.document, with_base, &first.writer, frame);
    try root(frame.document, with_base, &second.writer, frame);
    try root(frame.document, plain, &after.writer, frame);
    try std.testing.expectEqualStrings(before.written(), after.written());
    try std.testing.expectEqualStrings(first.written(), second.written());
    try std.testing.expect(std.mem.indexOf(u8, first.written(), "<base href=") != null);
}
