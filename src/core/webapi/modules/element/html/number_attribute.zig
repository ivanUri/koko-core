// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
//! Floating point attribute reflection for <progress> and <meter>.

const std = @import("std");
const Frame = @import("../../../../browser/Frame.zig");
const Element = @import("../../dom/Element.zig");
const String = @import("../../../../../support/string.zig").String;

/// HTML "rules for parsing floating-point number values": leading whitespace
/// and trailing garbage are ignored.
pub fn parse(input: []const u8) ?f64 {
    const text = std.mem.trimStart(u8, input, "\t\n\x0c\r ");
    var end: usize = 0;
    if (end < text.len and (text[end] == '-' or text[end] == '+')) end += 1;

    var digits = digitRun(text[end..]);
    end += digits;
    if (end < text.len and text[end] == '.') {
        const fraction = digitRun(text[end + 1 ..]);
        if (fraction > 0) end += 1 + fraction;
        digits += fraction;
    }
    if (digits == 0) return null;

    if (end < text.len and (text[end] == 'e' or text[end] == 'E')) {
        var exponent = end + 1;
        if (exponent < text.len and (text[exponent] == '-' or text[exponent] == '+')) exponent += 1;
        const length = digitRun(text[exponent..]);
        if (length > 0) end = exponent + length;
    }

    const value = std.fmt.parseFloat(f64, text[0..end]) catch return null;
    return if (std.math.isFinite(value)) value else null;
}

fn digitRun(text: []const u8) usize {
    var length: usize = 0;
    while (length < text.len and std.ascii.isDigit(text[length])) length += 1;
    return length;
}

pub fn get(element: *const Element, comptime name: []const u8) ?f64 {
    return parse(element.getAttributeSafe(comptime String.wrap(name)) orelse return null);
}

pub fn set(element: *Element, comptime name: []const u8, value: f64, frame: *Frame) !void {
    if (!std.math.isFinite(value)) return error.TypeError;
    // Number-to-string as JavaScript does it.
    const text = try (try frame.js.local.?.zigValueToJs(value, .{})).toStringSlice();
    try element.setAttributeSafe(comptime .wrap(name), .wrap(text), frame);
}

test "number_attribute: parses the leading floating point number" {
    try std.testing.expectEqual(@as(?f64, 1.5), parse("  1.5abc"));
    try std.testing.expectEqual(@as(?f64, -0.5), parse("-.5"));
    try std.testing.expectEqual(@as(?f64, 200), parse("+2e2"));
    try std.testing.expectEqual(@as(?f64, 3), parse("3."));
    try std.testing.expectEqual(@as(?f64, 7), parse("7e+"));
    try std.testing.expectEqual(@as(?f64, null), parse(""));
    try std.testing.expectEqual(@as(?f64, null), parse("."));
    try std.testing.expectEqual(@as(?f64, null), parse("abc"));
    try std.testing.expectEqual(@as(?f64, null), parse("1e999"));
}
