//! Conservative, bounded discovery of explicit modulepreload hints in the
//! initial HTML head. This is deliberately NOT a general HTML parser:
//! unsupported syntax ends discovery, and the real parser is authoritative.
const std = @import("std");

pub const max_bytes = 64 * 1024;
pub const max_hints = 16;
pub const Hints = struct {
    urls: [max_hints][]const u8 = undefined,
    len: usize = 0,

    pub fn items(self: *const Hints) []const []const u8 {
        return self.urls[0..self.len];
    }
};

fn space(c: u8) bool {
    return switch (c) {
        ' ', '\t', '\n', '\r', 0x0c => true,
        else => false,
    };
}

fn skipSpace(html: []const u8, pos: *usize) void {
    while (pos.* < html.len and space(html[pos.*])) pos.* += 1;
}

fn nameChar(c: u8) bool {
    return std.ascii.isAlphanumeric(c) or c == '-' or c == '_';
}

fn eq(a: []const u8, b: []const u8) bool {
    return std.ascii.eqlIgnoreCase(a, b);
}

const Tag = struct {
    name: []const u8,
    rel: ?[]const u8 = null,
    href: ?[]const u8 = null,
    charset: bool = false,
    meta_name: bool = false,
    meta_content: bool = false,
    other: bool = false,
    count: usize = 0,
};

// Only simple, fully closed tags. Reject entities and malformed syntax rather
// than guessing what URL the authoritative tokenizer will produce.
fn readTag(html: []const u8, pos: *usize) ?Tag {
    if (pos.* >= html.len or html[pos.*] != '<') return null;
    pos.* += 1;
    const start = pos.*;
    while (pos.* < html.len and nameChar(html[pos.*])) pos.* += 1;
    if (start == pos.*) return null;
    var tag: Tag = .{ .name = html[start..pos.*] };
    while (pos.* < html.len) {
        const before = pos.*;
        skipSpace(html, pos);
        if (pos.* >= html.len) return null;
        if (html[pos.*] == '>') {
            pos.* += 1;
            return tag;
        }
        if (html[pos.*] == '/' and pos.* + 1 < html.len and html[pos.* + 1] == '>') {
            // Only void elements have unambiguous slash-close syntax.
            if (!eq(tag.name, "link") and !eq(tag.name, "meta")) return null;
            pos.* += 2;
            return tag;
        }
        if (before == pos.*) return null;
        const attr_start = pos.*;
        while (pos.* < html.len and nameChar(html[pos.*])) pos.* += 1;
        if (attr_start == pos.*) return null;
        const attr = html[attr_start..pos.*];
        skipSpace(html, pos);
        if (pos.* >= html.len or html[pos.*] != '=') return null;
        pos.* += 1;
        skipSpace(html, pos);
        if (pos.* >= html.len) return null;
        const quote = html[pos.*];
        const value = if (quote == '"' or quote == '\'') blk: {
            pos.* += 1;
            const value_start = pos.*;
            while (pos.* < html.len and html[pos.*] != quote) pos.* += 1;
            if (pos.* == html.len) return null;
            const v = html[value_start..pos.*];
            pos.* += 1;
            break :blk v;
        } else blk: {
            const value_start = pos.*;
            while (pos.* < html.len and !space(html[pos.*]) and html[pos.*] != '>') {
                // In unquoted values a slash belongs to the value, even
                // immediately before '>'. Reject ambiguous/error syntax.
                switch (html[pos.*]) {
                    '"', '\'', '<', '=', '`', 0 => return null,
                    else => {},
                }
                pos.* += 1;
            }
            if (value_start == pos.*) return null;
            break :blk html[value_start..pos.*];
        };
        tag.count += 1;
        if (eq(attr, "rel")) {
            if (tag.rel != null) return null;
            tag.rel = value;
        } else if (eq(attr, "href")) {
            if (tag.href != null) return null;
            tag.href = value;
        } else if (eq(attr, "charset")) {
            if (tag.charset) return null;
            tag.charset = true;
        } else if (eq(attr, "name")) {
            if (tag.meta_name) return null;
            tag.meta_name = true;
        } else if (eq(attr, "content")) {
            if (tag.meta_content) return null;
            tag.meta_content = true;
        } else {
            tag.other = true;
        }
    }
    return null;
}

fn safeHref(href: []const u8) bool {
    if (href.len == 0 or href.len > 2048) return false;
    for (href) |c| {
        if (c < 0x21 or c >= 0x7f or c == '&' or c == '<' or c == '>' or c == '\\' or c == '#') return false;
    }
    // Limit speculative work to path-relative/root-relative resources.
    // Protocol-relative URLs and schemes have separate origin semantics.
    return !std.mem.startsWith(u8, href, "//") and std.mem.indexOfScalar(u8, href, ':') == null;
}

pub fn discover(input: []const u8) Hints {
    const html = input[0..@min(input.len, max_bytes)];
    var result: Hints = .{};
    var pos: usize = 0;
    skipSpace(html, &pos);
    const doctype = "<!doctype html>";
    if (html.len - pos >= doctype.len and eq(html[pos..][0..doctype.len], doctype)) {
        pos += doctype.len;
    }
    skipSpace(html, &pos);
    var tag = readTag(html, &pos) orelse return result;
    if (eq(tag.name, "html")) {
        skipSpace(html, &pos);
        tag = readTag(html, &pos) orelse return result;
    }
    if (!eq(tag.name, "head") or tag.count != 0) return result;

    while (result.len < max_hints) {
        skipSpace(html, &pos);
        const next = readTag(html, &pos) orelse break;
        if (eq(next.name, "meta") and !next.other and next.rel == null and next.href == null) {
            if (next.charset and next.count == 1) continue;
            if (next.meta_name and next.meta_content and next.count == 2) continue;
        }
        if (eq(next.name, "title") and next.count == 0) {
            // Only a simple title with an exact end tag. Any '<' in the
            // title body is an ambiguity boundary, not a candidate tag.
            const end = std.mem.indexOfScalarPos(u8, html, pos, '<') orelse break;
            const close = "</title>";
            if (html.len - end < close.len or !eq(html[end..][0..close.len], close)) break;
            pos = end + close.len;
            continue;
        }
        // No speculation across base, meta policy, script, template, comments,
        // complex raw text, foreign content, or any unknown parser state.
        if (!eq(next.name, "link")) break;
        if (next.other or next.charset or next.meta_name or next.meta_content or next.count != 2) break;
        const rel = next.rel orelse break;
        const href = next.href orelse break;
        // Ordinary stylesheet/icon links do not change the document base
        // or execute script. Continue discovery without prefetching them.
        if (eq(rel, "stylesheet") or eq(rel, "icon")) continue;
        if (!eq(rel, "modulepreload")) break;
        if (!safeHref(href)) continue;
        for (result.items()) |previous| {
            if (std.mem.eql(u8, previous, href)) break;
        } else {
            result.urls[result.len] = href;
            result.len += 1;
        }
    }
    return result;
}

test "prescan: bounded explicit head hints, duplicates and case" {
    const hints = discover("<!DOCTYPE html><html lang=\"en\"><head><meta charset=\"utf-8\"><LINK REL=\"modulepreload\" HREF=\"/a.js\"><link href=\"/a.js\" rel=\"modulepreload\"><link rel=\"modulepreload\" href=\"b.js\"><script>ignored</script>");
    try std.testing.expectEqual(@as(usize, 2), hints.len);
    try std.testing.expectEqualStrings("/a.js", hints.items()[0]);
    try std.testing.expectEqualStrings("b.js", hints.items()[1]);
}

test "prescan: does not cross policy, script or ambiguous markup" {
    const cases = [_][]const u8{
        "<head><base href=\"/other/\"><link rel=\"modulepreload\" href=\"a.js\">",
        "<head><meta http-equiv=\"Content-Security-Policy\" content=\"script-src 'none'\"><link rel=\"modulepreload\" href=\"a.js\">",
        "<head><script>const a = '<link rel=\"modulepreload\" href=\"a.js\">'</script>",
        "<head><!-- <link rel=\"modulepreload\" href=\"a.js\"> -->",
        "<head><template><link rel=\"modulepreload\" href=\"a.js\"></template>",
        "<head><link rel=\"modulepreload\" href=\"a.js\" crossorigin=\"use-credentials\">",
        "<head><link rel=\"modulepreload\" href=\"a.js\" integrity=\"sha384-test\">",
        "<head><link rel=\"modulepreload\" href=\"//other.test/a.js\">",
        "<head><link rel=\"modulepreload\" href=\"a&amp;b.js\">",
        "<head><link rel=\"modulepreload\" href=\"a.js\" href=\"b.js\">",
        "<head><link rel=\"modulepreload\" href=\"unterminated",
        "<body><link rel=\"modulepreload\" href=\"a.js\">",
    };
    for (cases) |html| try std.testing.expectEqual(@as(usize, 0), discover(html).len);
}

test "prescan: stops at hint budget" {
    var input: std.ArrayList(u8) = .empty;
    defer input.deinit(std.testing.allocator);
    try input.appendSlice(std.testing.allocator, "<head>");
    for (0..max_hints + 3) |i| {
        const tag = try std.fmt.allocPrint(std.testing.allocator, "<link rel=\"modulepreload\" href=\"/{d}.js\">", .{i});
        defer std.testing.allocator.free(tag);
        try input.appendSlice(std.testing.allocator, tag);
    }
    try std.testing.expectEqual(@as(usize, max_hints), discover(input.items).len);
}

test "prescan: accepts ordinary metadata and void markup" {
    const hints = discover("<!doctype html><html lang=en><head><meta charset=utf-8 /><meta name=viewport content=\"width=device-width\"><title>Example &amp; test</TITLE><link rel=modulepreload href=/a.js><link rel=\"modulepreload\" href=\"/b.js\"/>");
    try std.testing.expectEqual(@as(usize, 2), hints.len);
    try std.testing.expectEqualStrings("/a.js", hints.items()[0]);
    try std.testing.expectEqualStrings("/b.js", hints.items()[1]);
}

test "prescan: metadata policy and malformed raw text stop discovery" {
    const cases = [_][]const u8{
        "<head><meta name=x content=y http-equiv=Content-Security-Policy><link rel=modulepreload href=/a.js>",
        "<head><title>not <link rel=modulepreload href=/a.js></title>",
        "<head><title/><link rel=modulepreload href=/a.js>",
        "<head><link rel=modulepreload href=/a.js integrity=abc>",
    };
    for (cases) |html| try std.testing.expectEqual(@as(usize, 0), discover(html).len);
}

test "prescan: skips ordinary stylesheet and icon hints without fetching them" {
    const hints = discover("<head><link rel=stylesheet href=/style.css><link rel=icon href=/favicon.ico><link rel=modulepreload href=/dep.js>");
    try std.testing.expectEqual(@as(usize, 1), hints.len);
    try std.testing.expectEqualStrings("/dep.js", hints.items()[0]);
}
