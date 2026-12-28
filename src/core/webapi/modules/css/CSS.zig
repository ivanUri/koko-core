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
const numeric = @import("typed_om/numeric.zig");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

const CSS = @This();
pub const PropertyRegistration = Frame.RegisteredProperty;

pub const init: CSS = .{};

pub fn valueMatchesSyntax(syntax_: []const u8, value_: []const u8) bool {
    const syntax = std.mem.trim(u8, syntax_, &std.ascii.whitespace);
    const value = std.mem.trim(u8, value_, &std.ascii.whitespace);
    if (value.len == 0) return false;
    if (std.mem.eql(u8, syntax, "*")) return true;
    if (std.mem.eql(u8, syntax, "<length>") or std.mem.eql(u8, syntax, "<length-percentage>")) {
        const percent = std.mem.endsWith(u8, value, "%");
        if (percent and std.mem.eql(u8, syntax, "<length>")) return false;
        const unit_len: ?usize = if (percent) 1 else if (std.mem.endsWith(u8, value, "rem")) 3 else if (std.mem.endsWith(u8, value, "px") or std.mem.endsWith(u8, value, "em") or
            std.mem.endsWith(u8, value, "vh") or std.mem.endsWith(u8, value, "vw")) 2 else null;
        if (unit_len) |len| return finiteNumber(value[0 .. value.len - len]);
    }
    if (std.mem.eql(u8, syntax, "<percentage>")) return std.mem.endsWith(u8, value, "%");
    if (std.mem.eql(u8, syntax, "<number>")) return finiteNumber(value);
    if (std.mem.eql(u8, syntax, "<integer>")) {
        const number = std.fmt.parseFloat(f64, value) catch return false;
        return std.math.isFinite(number) and @trunc(number) == number;
    }
    if (std.mem.eql(u8, syntax, "<color>")) return value[0] == '#' or std.ascii.startsWithIgnoreCase(value, "rgb(") or std.ascii.startsWithIgnoreCase(value, "rgba(") or std.ascii.eqlIgnoreCase(value, "transparent");
    return false;
}

fn finiteNumber(value: []const u8) bool {
    const number = std.fmt.parseFloat(f64, value) catch return false;
    return std.math.isFinite(number);
}

// Keep `inherits` optional at the binding boundary so an explicitly supplied
// JavaScript `false` cannot be confused with the WebIDL dictionary default.
// The generic dictionary converter preserves an omitted member as null, while
// still converting an explicit false value to false.
const RegisterPropertyOptions = struct { name: []const u8, syntax: []const u8 = "*", inherits: ?bool = null, initialValue: []const u8 = "" };

pub fn registerProperty(_: *CSS, options: RegisterPropertyOptions, frame: *Frame) !void {
    if (options.name.len < 3 or !std.mem.startsWith(u8, options.name, "--")) return error.SyntaxError;
    if (!std.mem.eql(u8, options.syntax, "*") and (options.initialValue.len == 0 or !valueMatchesSyntax(options.syntax, options.initialValue))) return error.SyntaxError;
    try frame.registerProperty(.{
        .name = try frame.dupeString(options.name),
        .syntax = try frame.dupeString(options.syntax),
        .inherits = options.inherits orelse true,
        .initial_value = try frame.dupeString(options.initialValue),
    });
    frame.styleSheetChanged(null);
}

pub fn parseDimension(value: []const u8) ?f64 {
    const trimmed = std.mem.trim(u8, value, &std.ascii.whitespace);
    if (trimmed.len == 0) {
        return null;
    }

    if (std.mem.endsWith(u8, trimmed, "px")) {
        return std.fmt.parseFloat(f64, trimmed[0 .. trimmed.len - 2]) catch null;
    }
    if (std.mem.endsWith(u8, trimmed, "rem")) {
        const num = std.fmt.parseFloat(f64, trimmed[0 .. trimmed.len - 3]) catch return null;
        return num * 16.0;
    }
    if (std.mem.endsWith(u8, trimmed, "pt")) {
        const num = std.fmt.parseFloat(f64, trimmed[0 .. trimmed.len - 2]) catch return null;
        return num * (96.0 / 72.0);
    }
    if (std.mem.endsWith(u8, trimmed, "%")) {
        const num = std.fmt.parseFloat(f64, trimmed[0 .. trimmed.len - 1]) catch return null;
        return num * 10.0;
    }

    return std.fmt.parseFloat(f64, trimmed) catch null;
}

/// Escapes a CSS identifier string
/// https://drafts.csswg.org/cssom/#the-css.escape()-method
pub fn escape(_: *const CSS, value: []const u8, frame: *Frame) ![]const u8 {
    if (value.len == 0) {
        return "";
    }

    const first = value[0];
    if (first == '-' and value.len == 1) {
        return "\\-";
    }

    // Count how many characters we need for the output
    var out_len: usize = escapeLen(true, first);
    for (value[1..], 0..) |c, i| {
        // Second char (i==0) is a digit and first is '-', needs hex escape
        if (i == 0 and first == '-' and c >= '0' and c <= '9') {
            out_len += 2 + hexDigitsNeeded(c);
        } else {
            out_len += escapeLen(false, c);
        }
    }

    if (out_len == value.len) {
        return value;
    }

    const result = try frame.call_arena.alloc(u8, out_len);
    var pos: usize = 0;

    if (needsEscape(true, first)) {
        pos = writeEscape(true, result, first);
    } else {
        result[0] = first;
        pos = 1;
    }

    for (value[1..], 0..) |c, i| {
        // Second char (i==0) is a digit and first is '-', needs hex escape
        if (i == 0 and first == '-' and c >= '0' and c <= '9') {
            result[pos] = '\\';
            const hex_str = std.fmt.bufPrint(result[pos + 1 ..], "{x} ", .{c}) catch unreachable;
            pos += 1 + hex_str.len;
        } else if (!needsEscape(false, c)) {
            result[pos] = c;
            pos += 1;
        } else {
            pos += writeEscape(false, result[pos..], c);
        }
    }

    return result;
}

pub fn supports(_: *const CSS, property_or_condition: []const u8, value: ?[]const u8) bool {
    return @import("../../../browser/style_engine/CssValidation.zig").supports(property_or_condition, value);
}

fn escapeLen(comptime is_first: bool, c: u8) usize {
    if (needsEscape(is_first, c) == false) {
        return 1;
    }
    if (c == 0) {
        return "\u{FFFD}".len;
    }
    if (isHexEscape(c) or ((comptime is_first) and c >= '0' and c <= '9')) {
        // Will be escaped as \XX (backslash + 1-6 hex digits + space)
        return 2 + hexDigitsNeeded(c);
    }
    // Escaped as \C (backslash + character)
    return 2;
}

fn needsEscape(comptime is_first: bool, c: u8) bool {
    if (comptime is_first) {
        if (c >= '0' and c <= '9') {
            return true;
        }
    }

    // Characters that need escaping
    return switch (c) {
        0...0x1F, 0x7F => true,
        '!', '"', '#', '$', '%', '&', '\'', '(', ')', '*', '+', ',', '.', '/', ':', ';', '<', '=', '>', '?', '@', '[', '\\', ']', '^', '`', '{', '|', '}', '~' => true,
        ' ' => true,
        else => false,
    };
}

fn isHexEscape(c: u8) bool {
    return (c >= 0x00 and c <= 0x1F) or c == 0x7F;
}

fn hexDigitsNeeded(c: u8) usize {
    if (c < 0x10) {
        return 1;
    }
    return 2;
}

fn writeEscape(comptime is_first: bool, buf: []u8, c: u8) usize {
    if (c == 0) {
        // NULL character becomes replacement character (no backslash)
        const replacement = "\u{FFFD}";
        @memcpy(buf[0..replacement.len], replacement);
        return replacement.len;
    }

    buf[0] = '\\';
    var data = buf[1..];

    if (isHexEscape(c) or ((comptime is_first) and c >= '0' and c <= '9')) {
        const hex_str = std.fmt.bufPrint(data, "{x} ", .{c}) catch unreachable;
        return 1 + hex_str.len;
    }

    data[0] = c;
    return 2;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(CSS);

    pub const Meta = struct {
        // `Css` is the internal bridge identity for the namespace object;
        // the Window accessor exposes it as the Web API global `CSS`.
        pub const name = "Css";
        // Keep the public WebIDL/global identity explicit. The inventory must
        // not infer it from the Zig owner name, because this namespace is
        // exposed through Window rather than as the bridge class name.
        pub const webidl_name = "CSS";

        // Per the CSSOM spec, CSS is a namespace object — members are own
        // properties so Object.entries(CSS) returns them.
        pub const own_properties = true;

        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };

    pub const number = bridge.function(numeric.Factory("number").make, .{});
    pub const percent = bridge.function(numeric.Factory("percent").make, .{});
    pub const em = bridge.function(numeric.Factory("em").make, .{});
    pub const ex = bridge.function(numeric.Factory("ex").make, .{});
    pub const ch = bridge.function(numeric.Factory("ch").make, .{});
    pub const ic = bridge.function(numeric.Factory("ic").make, .{});
    pub const rem = bridge.function(numeric.Factory("rem").make, .{});
    pub const lh = bridge.function(numeric.Factory("lh").make, .{});
    pub const rlh = bridge.function(numeric.Factory("rlh").make, .{});
    pub const vw = bridge.function(numeric.Factory("vw").make, .{});
    pub const vh = bridge.function(numeric.Factory("vh").make, .{});
    pub const vi = bridge.function(numeric.Factory("vi").make, .{});
    pub const vb = bridge.function(numeric.Factory("vb").make, .{});
    pub const vmin = bridge.function(numeric.Factory("vmin").make, .{});
    pub const vmax = bridge.function(numeric.Factory("vmax").make, .{});
    pub const cm = bridge.function(numeric.Factory("cm").make, .{});
    pub const mm = bridge.function(numeric.Factory("mm").make, .{});
    pub const Q = bridge.function(numeric.Factory("Q").make, .{});
    pub const in = bridge.function(numeric.Factory("in").make, .{});
    pub const pt = bridge.function(numeric.Factory("pt").make, .{});
    pub const pc = bridge.function(numeric.Factory("pc").make, .{});
    pub const px = bridge.function(numeric.Factory("px").make, .{});
    pub const deg = bridge.function(numeric.Factory("deg").make, .{});
    pub const grad = bridge.function(numeric.Factory("grad").make, .{});
    pub const rad = bridge.function(numeric.Factory("rad").make, .{});
    pub const turn = bridge.function(numeric.Factory("turn").make, .{});
    pub const s = bridge.function(numeric.Factory("s").make, .{});
    pub const ms = bridge.function(numeric.Factory("ms").make, .{});
    pub const Hz = bridge.function(numeric.Factory("Hz").make, .{});
    pub const kHz = bridge.function(numeric.Factory("kHz").make, .{});
    pub const dpi = bridge.function(numeric.Factory("dpi").make, .{});
    pub const dpcm = bridge.function(numeric.Factory("dpcm").make, .{});
    pub const dppx = bridge.function(numeric.Factory("dppx").make, .{});
    pub const fr = bridge.function(numeric.Factory("fr").make, .{});
    pub const x = bridge.function(numeric.Factory("x").make, .{});
    pub const rex = bridge.function(numeric.Factory("rex").make, .{});
    pub const rch = bridge.function(numeric.Factory("rch").make, .{});
    pub const ric = bridge.function(numeric.Factory("ric").make, .{});
    pub const cap = bridge.function(numeric.Factory("cap").make, .{});
    pub const rcap = bridge.function(numeric.Factory("rcap").make, .{});
    pub const svw = bridge.function(numeric.Factory("svw").make, .{});
    pub const svh = bridge.function(numeric.Factory("svh").make, .{});
    pub const svi = bridge.function(numeric.Factory("svi").make, .{});
    pub const svb = bridge.function(numeric.Factory("svb").make, .{});
    pub const svmin = bridge.function(numeric.Factory("svmin").make, .{});
    pub const svmax = bridge.function(numeric.Factory("svmax").make, .{});
    pub const lvw = bridge.function(numeric.Factory("lvw").make, .{});
    pub const lvh = bridge.function(numeric.Factory("lvh").make, .{});
    pub const lvi = bridge.function(numeric.Factory("lvi").make, .{});
    pub const lvb = bridge.function(numeric.Factory("lvb").make, .{});
    pub const lvmin = bridge.function(numeric.Factory("lvmin").make, .{});
    pub const lvmax = bridge.function(numeric.Factory("lvmax").make, .{});
    pub const dvw = bridge.function(numeric.Factory("dvw").make, .{});
    pub const dvh = bridge.function(numeric.Factory("dvh").make, .{});
    pub const dvi = bridge.function(numeric.Factory("dvi").make, .{});
    pub const dvb = bridge.function(numeric.Factory("dvb").make, .{});
    pub const dvmin = bridge.function(numeric.Factory("dvmin").make, .{});
    pub const dvmax = bridge.function(numeric.Factory("dvmax").make, .{});
    pub const cqw = bridge.function(numeric.Factory("cqw").make, .{});
    pub const cqh = bridge.function(numeric.Factory("cqh").make, .{});
    pub const cqi = bridge.function(numeric.Factory("cqi").make, .{});
    pub const cqb = bridge.function(numeric.Factory("cqb").make, .{});
    pub const cqmin = bridge.function(numeric.Factory("cqmin").make, .{});
    pub const cqmax = bridge.function(numeric.Factory("cqmax").make, .{});

    pub const escape = bridge.function(CSS.escape, .{});
    pub const supports = bridge.function(CSS.supports, .{});
    pub const registerProperty = bridge.function(CSS.registerProperty, .{ .dom_exception = true });
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: CSS" {
    try testing.htmlRunner("css.html", .{});
}

test "CSS registerProperty grammar" {
    try std.testing.expect(valueMatchesSyntax("<length>", "30px"));
    try std.testing.expect(!valueMatchesSyntax("<length>", "banana"));
    try std.testing.expect(valueMatchesSyntax("<length-percentage>", "25%"));
    try std.testing.expect(valueMatchesSyntax("<color>", "rgb(5, 6, 7)"));
}

test "WebApi: shared Stylo CSS validation" {
    try testing.htmlRunner("regression/stylo_css_validation.html", .{});
}
