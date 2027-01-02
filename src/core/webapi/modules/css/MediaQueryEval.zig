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

//! Minimal CSS Media Query evaluator.
//!
//! This is **not** a complete CSS Media Queries Level 4 implementation. It
//! supports the syntactic shapes that real-world web code (responsive
//! frameworks, fingerprint probes) actually emits today:
//!
//!   * media type `screen` / `all` / `print`
//!   * `(feature)` boolean form
//!   * `(feature: value)` plain form
//!   * `(min-feature: value)` / `(max-feature: value)` range form
//!   * boolean combinators `not`, `and`, `or`, `,` (comma list)
//!
//! Units handled: `px`, `dppx`, `dpi`, `dpcm`. Unitless ratios for
//! `aspect-ratio` (e.g. `16/9`) are not yet handled and evaluate to false.
//!
//! Features evaluated against the current viewport/screen state. Anything
//! the evaluator does not understand returns `false` (deterministic "not
//! matched") rather than throwing, which matches CSS conformance behavior
//! for unknown features.

const std = @import("std");

pub const Viewport = struct {
    width_px: u32,
    height_px: u32,
    device_width_px: u32,
    device_height_px: u32,
    device_pixel_ratio: f64,
    color_scheme: ColorScheme = .light,
    reduced_motion: bool = false,
    color_bits: u32 = 8,
    monochrome_bits: u32 = 0,
    inverted_colors: bool = false,
    forced_colors: bool = false,
    hover: HoverCapability = .hover,
    pointer: PointerCapability = .fine,
    display_mode: DisplayMode = .browser,
    color_gamut: ColorGamut = .p3,
    // Koko's current media environment is a non-printing, fast display.
    // Keep this as an explicit capability so `update` follows media-query
    // semantics instead of being treated as an unknown feature.
    update: UpdateCapability = .fast,

    pub const ColorScheme = enum { light, dark };
    pub const HoverCapability = enum { hover, none };
    pub const PointerCapability = enum { fine, coarse, none };
    pub const DisplayMode = enum { fullscreen, standalone, @"minimal-ui", browser };
    pub const ColorGamut = enum { rec2020, p3, srgb };
    pub const UpdateCapability = enum { none, slow, fast };
};

pub fn matches(query: []const u8, vp: Viewport) bool {
    var p: Parser = .{ .src = query };
    return p.parseQueryList(vp);
}

const Parser = struct {
    src: []const u8,
    pos: usize = 0,

    fn peek(self: *Parser) ?u8 {
        if (self.pos >= self.src.len) return null;
        return self.src[self.pos];
    }

    fn advance(self: *Parser) void {
        self.pos += 1;
    }

    fn skipWs(self: *Parser) void {
        while (self.pos < self.src.len) : (self.pos += 1) {
            const c = self.src[self.pos];
            if (c != ' ' and c != '\t' and c != '\n' and c != '\r') break;
        }
    }

    fn eatChar(self: *Parser, c: u8) bool {
        self.skipWs();
        if (self.peek() == c) {
            self.advance();
            return true;
        }
        return false;
    }

    fn eatKeyword(self: *Parser, kw: []const u8) bool {
        self.skipWs();
        if (self.pos + kw.len > self.src.len) return false;
        const slice = self.src[self.pos .. self.pos + kw.len];
        if (!std.ascii.eqlIgnoreCase(slice, kw)) return false;
        // Must end at non-ident char.
        const after = self.pos + kw.len;
        if (after < self.src.len and isIdent(self.src[after])) return false;
        self.pos = after;
        return true;
    }

    fn isIdent(c: u8) bool {
        return std.ascii.isAlphanumeric(c) or c == '-' or c == '_';
    }

    fn readIdent(self: *Parser) []const u8 {
        self.skipWs();
        const start = self.pos;
        while (self.pos < self.src.len and isIdent(self.src[self.pos])) {
            self.pos += 1;
        }
        return self.src[start..self.pos];
    }

    /// Parses a comma-separated list of media queries. Returns true if any
    /// query in the list matches.
    fn parseQueryList(self: *Parser, vp: Viewport) bool {
        var any_match = false;
        while (true) {
            const m = self.parseMediaQuery(vp);
            if (m) |matched| {
                if (matched) any_match = true;
            }
            self.skipWs();
            if (!self.eatChar(',')) break;
        }
        return any_match;
    }

    /// Returns null for a syntactically invalid query. This distinction is
    /// required for expressions such as `not all and (update: ?)`; an
    /// invalid feature must invalidate the query rather than being turned
    /// into true by `not`.
    fn parseMediaQuery(self: *Parser, vp: Viewport) ?bool {
        // [ not ]? ( <type> | <feature> ) ( and ( <type> | <feature> ) )*
        const negate = self.eatKeyword("not");
        // `only` hides a query from legacy parsers; it changes nothing here.
        if (!negate) _ = self.eatKeyword("only");
        const first = self.parseTermOrFalse(vp) orelse return null;
        var combined = first;
        while (self.eatKeyword("and")) {
            const next = self.parseTermOrFalse(vp) orelse return null;
            combined = combined and next;
        }
        return if (negate) !combined else combined;
    }

    fn parseTermOrFalse(self: *Parser, vp: Viewport) ?bool {
        self.skipWs();
        if (self.peek() == '(') {
            self.advance();
            const r = self.parseFeature(vp);
            self.skipWs();
            _ = self.eatChar(')');
            return r;
        }
        // Bare media type: `all`, `screen`, `print`.
        const id = self.readIdent();
        if (std.ascii.eqlIgnoreCase(id, "all")) return true;
        if (std.ascii.eqlIgnoreCase(id, "screen")) return true;
        if (std.ascii.eqlIgnoreCase(id, "print")) return false;
        // An unknown media type makes the media query invalid. Returning
        // null preserves that distinction through `not` and `and`.
        return null;
    }

    fn parseFeature(self: *Parser, vp: Viewport) ?bool {
        self.skipWs();
        const name_raw = self.readIdent();
        if (name_raw.len == 0) return null;

        // Lowercase into a fixed buffer; feature names are short.
        var lower_buf: [64]u8 = undefined;
        if (name_raw.len > lower_buf.len) return null;
        for (name_raw, 0..) |c, i| lower_buf[i] = std.ascii.toLower(c);
        const name = lower_buf[0..name_raw.len];

        // Strip min-/max- prefix.
        var bound: enum { exact, min, max } = .exact;
        var feat = name;
        if (std.mem.startsWith(u8, feat, "min-")) {
            bound = .min;
            feat = feat[4..];
        } else if (std.mem.startsWith(u8, feat, "max-")) {
            bound = .max;
            feat = feat[4..];
        }

        self.skipWs();
        if (!self.eatChar(':')) {
            // Boolean form: `(feature)` matches iff feature is "truthy".
            if (!isKnownFeature(feat)) return null;
            return featureBoolean(feat, vp);
        }

        // `(feature: value)` form.
        const value = self.readValue();
        if (!isKnownFeature(feat)) return null;
        if (std.mem.eql(u8, feat, "update")) {
            if (std.ascii.eqlIgnoreCase(value, "none")) return vp.update == .none;
            if (std.ascii.eqlIgnoreCase(value, "slow")) return vp.update == .slow;
            if (std.ascii.eqlIgnoreCase(value, "fast")) return vp.update == .fast;
            // The feature is known, but the value is not in its grammar.
            return null;
        }
        return matchValue(feat, bound, value, vp);
    }

    fn readValue(self: *Parser) []const u8 {
        self.skipWs();
        const start = self.pos;
        while (self.pos < self.src.len and self.src[self.pos] != ')' and self.src[self.pos] != ',') {
            self.pos += 1;
        }
        return std.mem.trim(u8, self.src[start..self.pos], &std.ascii.whitespace);
    }
};

fn isKnownFeature(feat: []const u8) bool {
    return std.mem.eql(u8, feat, "width") or
        std.mem.eql(u8, feat, "height") or
        std.mem.eql(u8, feat, "device-width") or
        std.mem.eql(u8, feat, "device-height") or
        std.mem.eql(u8, feat, "resolution") or
        std.mem.eql(u8, feat, "orientation") or
        std.mem.eql(u8, feat, "prefers-color-scheme") or
        std.mem.eql(u8, feat, "prefers-reduced-motion") or
        std.mem.eql(u8, feat, "monochrome") or
        std.mem.eql(u8, feat, "inverted-colors") or
        std.mem.eql(u8, feat, "forced-colors") or
        std.mem.eql(u8, feat, "any-hover") or
        std.mem.eql(u8, feat, "hover") or
        std.mem.eql(u8, feat, "any-pointer") or
        std.mem.eql(u8, feat, "pointer") or
        std.mem.eql(u8, feat, "device-aspect-ratio") or
        std.mem.eql(u8, feat, "display-mode") or
        std.mem.eql(u8, feat, "color-gamut") or
        std.mem.eql(u8, feat, "color") or
        std.mem.eql(u8, feat, "update");
}

fn featureBoolean(feat: []const u8, vp: Viewport) bool {
    if (std.mem.eql(u8, feat, "width")) return vp.width_px > 0;
    if (std.mem.eql(u8, feat, "height")) return vp.height_px > 0;
    if (std.mem.eql(u8, feat, "device-width")) return vp.device_width_px > 0;
    if (std.mem.eql(u8, feat, "device-height")) return vp.device_height_px > 0;
    if (std.mem.eql(u8, feat, "resolution")) return vp.device_pixel_ratio > 0;
    if (std.mem.eql(u8, feat, "color")) return vp.color_bits > 0;
    if (std.mem.eql(u8, feat, "monochrome")) return vp.monochrome_bits > 0;
    if (std.mem.eql(u8, feat, "any-pointer") or std.mem.eql(u8, feat, "pointer")) return vp.pointer != .none;
    if (std.mem.eql(u8, feat, "any-hover") or std.mem.eql(u8, feat, "hover")) return vp.hover == .hover;
    if (std.mem.eql(u8, feat, "prefers-color-scheme")) return true;
    if (std.mem.eql(u8, feat, "prefers-reduced-motion")) return true;
    // macOS Chrome does not support inverted-colors — neither boolean nor value forms match.
    if (std.mem.eql(u8, feat, "inverted-colors")) return false;
    if (std.mem.eql(u8, feat, "forced-colors")) return vp.forced_colors;
    if (std.mem.eql(u8, feat, "display-mode")) return true;
    if (std.mem.eql(u8, feat, "color-gamut")) return true;
    if (std.mem.eql(u8, feat, "update")) return vp.update != .none;
    return false;
}

fn matchValue(
    feat: []const u8,
    bound: anytype,
    value_raw: []const u8,
    vp: Viewport,
) bool {
    // Pixel-valued features.
    const Px = struct {
        fn cmp(b: @TypeOf(bound), actual: u32, want: u32) bool {
            return switch (b) {
                .exact => actual == want,
                .min => actual >= want,
                .max => actual <= want,
            };
        }
    };

    if (std.mem.eql(u8, feat, "width")) {
        const v = parseLength(value_raw) orelse return false;
        return Px.cmp(bound, vp.width_px, v);
    }
    if (std.mem.eql(u8, feat, "height")) {
        const v = parseLength(value_raw) orelse return false;
        return Px.cmp(bound, vp.height_px, v);
    }
    if (std.mem.eql(u8, feat, "device-width")) {
        const v = parseLength(value_raw) orelse return false;
        return Px.cmp(bound, vp.device_width_px, v);
    }
    if (std.mem.eql(u8, feat, "device-height")) {
        const v = parseLength(value_raw) orelse return false;
        return Px.cmp(bound, vp.device_height_px, v);
    }
    if (std.mem.eql(u8, feat, "resolution")) {
        const v = parseResolution(value_raw) orelse return false;
        return switch (bound) {
            .exact => approxEq(vp.device_pixel_ratio, v),
            .min => vp.device_pixel_ratio >= v,
            .max => vp.device_pixel_ratio <= v,
        };
    }
    if (std.mem.eql(u8, feat, "orientation")) {
        const want_landscape = std.ascii.eqlIgnoreCase(value_raw, "landscape");
        const want_portrait = std.ascii.eqlIgnoreCase(value_raw, "portrait");
        const is_landscape = vp.width_px >= vp.height_px;
        if (want_landscape) return is_landscape;
        if (want_portrait) return !is_landscape;
        return false;
    }
    if (std.mem.eql(u8, feat, "prefers-color-scheme")) {
        const want_light = std.ascii.eqlIgnoreCase(value_raw, "light");
        const want_dark = std.ascii.eqlIgnoreCase(value_raw, "dark");
        if (want_light) return vp.color_scheme == .light;
        if (want_dark) return vp.color_scheme == .dark;
        return false;
    }
    if (std.mem.eql(u8, feat, "prefers-reduced-motion")) {
        const want_reduce = std.ascii.eqlIgnoreCase(value_raw, "reduce");
        const want_no = std.ascii.eqlIgnoreCase(value_raw, "no-preference");
        if (want_reduce) return vp.reduced_motion;
        if (want_no) return !vp.reduced_motion;
        return false;
    }
    if (std.mem.eql(u8, feat, "color") or std.mem.eql(u8, feat, "monochrome")) {
        const actual = if (std.mem.eql(u8, feat, "color")) vp.color_bits else vp.monochrome_bits;
        const bits = std.fmt.parseInt(u32, std.mem.trim(u8, value_raw, &std.ascii.whitespace), 10) catch return false;
        return Px.cmp(bound, actual, bits);
    }
    if (std.mem.eql(u8, feat, "inverted-colors")) return false;
    if (std.mem.eql(u8, feat, "forced-colors")) {
        if (std.ascii.eqlIgnoreCase(value_raw, "active")) return vp.forced_colors;
        if (std.ascii.eqlIgnoreCase(value_raw, "none")) return !vp.forced_colors;
        return false;
    }
    if (std.mem.eql(u8, feat, "any-hover") or std.mem.eql(u8, feat, "hover")) {
        if (std.ascii.eqlIgnoreCase(value_raw, "hover")) return vp.hover == .hover;
        if (std.ascii.eqlIgnoreCase(value_raw, "none")) return vp.hover == .none;
        return false;
    }
    if (std.mem.eql(u8, feat, "any-pointer") or std.mem.eql(u8, feat, "pointer")) {
        if (std.ascii.eqlIgnoreCase(value_raw, "fine")) return vp.pointer == .fine;
        if (std.ascii.eqlIgnoreCase(value_raw, "coarse")) return vp.pointer == .coarse;
        if (std.ascii.eqlIgnoreCase(value_raw, "none")) return vp.pointer == .none;
        return false;
    }
    if (std.mem.eql(u8, feat, "device-aspect-ratio")) {
        return aspectRatioMatches(value_raw, vp.device_width_px, vp.device_height_px);
    }
    if (std.mem.eql(u8, feat, "display-mode")) {
        if (std.ascii.eqlIgnoreCase(value_raw, "fullscreen")) return vp.display_mode == .fullscreen;
        if (std.ascii.eqlIgnoreCase(value_raw, "standalone")) return vp.display_mode == .standalone;
        if (std.ascii.eqlIgnoreCase(value_raw, "minimal-ui")) return vp.display_mode == .@"minimal-ui";
        if (std.ascii.eqlIgnoreCase(value_raw, "browser")) return vp.display_mode == .browser;
        return false;
    }
    if (std.mem.eql(u8, feat, "color-gamut")) {
        if (std.ascii.eqlIgnoreCase(value_raw, "rec2020")) return vp.color_gamut == .rec2020;
        if (std.ascii.eqlIgnoreCase(value_raw, "p3")) return vp.color_gamut == .p3 or vp.color_gamut == .rec2020;
        if (std.ascii.eqlIgnoreCase(value_raw, "srgb")) return true;
        return false;
    }
    return false;
}

fn aspectRatioMatches(value_raw: []const u8, width: u32, height: u32) bool {
    const slash = std.mem.indexOfScalar(u8, value_raw, '/') orelse return false;
    const w = std.fmt.parseInt(u32, std.mem.trim(u8, value_raw[0..slash], &std.ascii.whitespace), 10) catch return false;
    const h = std.fmt.parseInt(u32, std.mem.trim(u8, value_raw[slash + 1 ..], &std.ascii.whitespace), 10) catch return false;
    if (w == 0 or h == 0 or height == 0) return false;
    const lhs = @as(u64, width) * h;
    const rhs = @as(u64, height) * w;
    return lhs == rhs;
}

fn parseLength(s: []const u8) ?u32 {
    if (std.mem.endsWith(u8, s, "px")) {
        const num = std.mem.trim(u8, s[0 .. s.len - 2], &std.ascii.whitespace);
        const f = std.fmt.parseFloat(f64, num) catch return null;
        if (f < 0) return null;
        return @intFromFloat(@round(f));
    }
    // Unitless 0 is allowed by spec.
    if (std.mem.eql(u8, std.mem.trim(u8, s, &std.ascii.whitespace), "0")) return 0;
    return null;
}

fn parseResolution(s: []const u8) ?f64 {
    if (std.mem.endsWith(u8, s, "dppx")) {
        const num = std.mem.trim(u8, s[0 .. s.len - 4], &std.ascii.whitespace);
        return std.fmt.parseFloat(f64, num) catch null;
    }
    if (std.mem.endsWith(u8, s, "dpi")) {
        const num = std.mem.trim(u8, s[0 .. s.len - 3], &std.ascii.whitespace);
        const dpi = std.fmt.parseFloat(f64, num) catch return null;
        return dpi / 96.0;
    }
    if (std.mem.endsWith(u8, s, "dpcm")) {
        const num = std.mem.trim(u8, s[0 .. s.len - 4], &std.ascii.whitespace);
        const dpcm = std.fmt.parseFloat(f64, num) catch return null;
        return (dpcm * 2.54) / 96.0;
    }
    return null;
}

fn approxEq(a: f64, b: f64) bool {
    const diff = if (a > b) a - b else b - a;
    return diff < 0.001;
}

/// Features Koko answers for matchMedia that the cascade engine does not parse.
const cascade_missing_features = [_][]const u8{ "color", "color-gamut", "monochrome", "forced-colors", "display-mode", "update" };

/// What the text being lowered is.
pub const CascadeInput = enum { stylesheet, media_list };

/// Rewrites the features the cascade engine lacks into constants it does parse,
/// using the same evaluation as matchMedia so both answer alike. A feature or
/// value this evaluator does not understand is left for the engine to treat as
/// unknown. Returns null when nothing had to change.
pub fn lowerForCascade(allocator: std.mem.Allocator, css: []const u8, kind: CascadeInput, vp: Viewport) !?[]const u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var copied: usize = 0;
    var in_prelude = kind == .media_list;
    var i: usize = 0;
    while (i < css.len) {
        switch (css[i]) {
            '\\' => i += 2,
            '/' => if (i + 1 < css.len and css[i + 1] == '*') {
                i = if (std.mem.indexOfPos(u8, css, i + 2, "*/")) |end| end + 2 else css.len;
            } else {
                i += 1;
            },
            '"', '\'' => |quote| {
                i += 1;
                while (i < css.len and css[i] != quote and css[i] != '\n') {
                    i += if (css[i] == '\\') 2 else 1;
                }
                i += 1;
            },
            '@' => {
                if (std.ascii.startsWithIgnoreCase(css[i..], "@media")) in_prelude = true;
                i += 1;
            },
            '{', ';', '}' => {
                if (kind == .stylesheet) in_prelude = false;
                i += 1;
            },
            '(' => {
                const end = std.mem.indexOfAnyPos(u8, css, i + 1, "(){};") orelse css.len;
                if (!in_prelude or end >= css.len or css[end] != ')') {
                    i += 1;
                    continue;
                }
                if (lowerFeature(css[i + 1 .. end], vp)) |constant| {
                    try out.appendSlice(allocator, css[copied..i]);
                    try out.appendSlice(allocator, constant);
                    copied = end + 1;
                }
                i = end + 1;
            },
            else => i += 1,
        }
    }
    if (copied == 0) return null;
    try out.appendSlice(allocator, css[copied..]);
    return try out.toOwnedSlice(allocator);
}

/// The constant standing for `(inner)`, or null to keep the original text.
fn lowerFeature(inner: []const u8, vp: Viewport) ?[]const u8 {
    var p: Parser = .{ .src = inner };
    const name = p.readIdent();
    p.skipWs();
    // Anything but `name` or `name: value`, a range comparison for one, is not ours.
    if (p.pos < inner.len and inner[p.pos] != ':') return null;

    var feature = name;
    for ([_][]const u8{ "min-", "max-" }) |prefix| {
        if (std.ascii.startsWithIgnoreCase(feature, prefix)) feature = feature[prefix.len..];
    }
    for (cascade_missing_features) |missing| {
        if (std.ascii.eqlIgnoreCase(feature, missing)) break;
    } else return null;

    p.pos = 0;
    const result = p.parseFeature(vp) orelse return null;
    // Every viewport is wider than a negative width; `scan` never matches.
    return if (result) "(min-width: 0px)" else "(scan: interlace)";
}

const testing = std.testing;

test "cascade lowering agrees with matchMedia" {
    const vp: Viewport = .{ .width_px = 800, .height_px = 600, .device_width_px = 800, .device_height_px = 600, .device_pixel_ratio = 1 };
    const lowered = (try lowerForCascade(testing.allocator, "@media only screen and (min-color: 8), (monochrome) { a::after { content: '(color)' } } @supports (color: red) {}", .stylesheet, vp)).?;
    defer testing.allocator.free(lowered);
    try testing.expectEqualStrings("@media only screen and (min-width: 0px), (scan: interlace) { a::after { content: '(color)' } } @supports (color: red) {}", lowered);
    try testing.expectEqual(null, try lowerForCascade(testing.allocator, "(min-width: 1px) and (inverted-colors)", .media_list, vp));
    try testing.expectEqual(null, try lowerForCascade(testing.allocator, "(color >= 4), (update: sometimes)", .media_list, vp));
    try testing.expect(matches("only screen and (max-monochrome: 0)", vp));
    try testing.expect(matches("(color: 8)", vp));
}

test "device-width and device-height exact" {
    const vp: Viewport = .{
        .width_px = 1920,
        .height_px = 1080,
        .device_width_px = 1920,
        .device_height_px = 1080,
        .device_pixel_ratio = 1.0,
    };
    try testing.expect(matches("(device-width: 1920px) and (device-height: 1080px)", vp));
    try testing.expect(!matches("(device-width: 800px)", vp));
}

test "resolution dppx" {
    const vp: Viewport = .{
        .width_px = 1920,
        .height_px = 1080,
        .device_width_px = 1920,
        .device_height_px = 1080,
        .device_pixel_ratio = 1.0,
    };
    try testing.expect(matches("(resolution: 1dppx)", vp));
    try testing.expect(!matches("(resolution: 2dppx)", vp));
}

test "min/max width" {
    const vp: Viewport = .{
        .width_px = 1920,
        .height_px = 1080,
        .device_width_px = 1920,
        .device_height_px = 1080,
        .device_pixel_ratio = 1.0,
    };
    try testing.expect(matches("(min-width: 800px)", vp));
    try testing.expect(matches("(max-width: 2000px)", vp));
    try testing.expect(!matches("(min-width: 3000px)", vp));
}

test "comma list and not" {
    const vp: Viewport = .{
        .width_px = 1920,
        .height_px = 1080,
        .device_width_px = 1920,
        .device_height_px = 1080,
        .device_pixel_ratio = 1.0,
    };
    try testing.expect(matches("print, (min-width: 800px)", vp));
    try testing.expect(!matches("not all", vp));
    try testing.expect(matches("not (max-width: 100px)", vp));
}

test "prefers-color-scheme" {
    const vp: Viewport = .{
        .width_px = 1920,
        .height_px = 1080,
        .device_width_px = 1920,
        .device_height_px = 1080,
        .device_pixel_ratio = 1.0,
        .color_scheme = .light,
    };
    try testing.expect(matches("(prefers-color-scheme: light)", vp));
    try testing.expect(!matches("(prefers-color-scheme: dark)", vp));
}

test "update media feature" {
    const fast: Viewport = .{
        .width_px = 1920,
        .height_px = 1080,
        .device_width_px = 1920,
        .device_height_px = 1080,
        .device_pixel_ratio = 1.0,
        .update = .fast,
    };
    try testing.expect(matches("(update)", fast));
    try testing.expect(matches("(update: fast)", fast));
    try testing.expect(!matches("(update: slow)", fast));
    try testing.expect(!matches("(update: none)", fast));
    try testing.expect(!matches("(update: ?)", fast));
    try testing.expect(!matches("(update: 10px)", fast));
    try testing.expect(!matches("(update: 0)", fast));

    var slow = fast;
    slow.update = .slow;
    try testing.expect(matches("(update: slow)", slow));
    try testing.expect(!matches("(update: fast)", slow));
    // `not` must not turn an unknown value into a match: invalid features
    // invalidate the complete media query before boolean negation applies.
    try testing.expect(!matches("not (update: slow)", slow));
    try testing.expect(!matches("not (update: ?)", slow));
}
