//! Explicit WebIDL float/double conversions. V8 supplies ECMAScript ToNumber.
//! https://webidl.spec.whatwg.org/#es-float
const std = @import("std");

pub fn fromNumber(comptime T: type, value: f64, comptime restricted: bool) error{TypeError}!T {
    if (T != f32 and T != f64) @compileError("Unsupported WebIDL float type");
    if (restricted and !std.math.isFinite(value)) return error.TypeError;
    const result: T = @floatCast(value);
    // A finite double may overflow when rounded to IEEE binary32.
    if (restricted and !std.math.isFinite(result)) return error.TypeError;
    return result;
}

// Distinct native argument wrappers let the binding declare the exact IDL
// conversion without changing legacy f32/f64 users, dictionaries, or returns.
pub fn Argument(comptime T: type, comptime restricted: bool) type {
    return struct {
        value: T,

        pub const is_restricted = restricted;

        pub fn fromValue(value: anytype) !@This() {
            return .{ .value = try fromNumber(T, try value.toF64(), restricted) };
        }
    };
}

pub const Float = Argument(f32, true);
pub const Double = Argument(f64, true);
pub const UnrestrictedFloat = Argument(f32, false);
pub const UnrestrictedDouble = Argument(f64, false);

pub fn isArgument(comptime T: type) bool {
    return T == Float or T == Double or T == UnrestrictedFloat or T == UnrestrictedDouble;
}

test "WebIDL floating-point conversion reference vectors" {
    const testing = std.testing;
    try testing.expectEqual(@as(u32, 0x00000000), @as(u32, @bitCast(try fromNumber(f32, 0.0, true))));
    try testing.expectEqual(@as(u32, 0x80000000), @as(u32, @bitCast(try fromNumber(f32, -0.0, true))));
    try testing.expectEqual(@as(u32, 0x3f800000), @as(u32, @bitCast(try fromNumber(f32, 1.0, true))));
    try testing.expectEqual(@as(u32, 0xbf800000), @as(u32, @bitCast(try fromNumber(f32, -1.0, true))));
    try testing.expectEqual(@as(u32, 0x3dcccccd), @as(u32, @bitCast(try fromNumber(f32, 0.1, true))));
    try testing.expectEqual(@as(u32, 0xbdcccccd), @as(u32, @bitCast(try fromNumber(f32, -0.1, true))));
    try testing.expectError(error.TypeError, fromNumber(f32, std.math.nan(f64), true));
    try testing.expectError(error.TypeError, fromNumber(f32, std.math.inf(f64), true));
    try testing.expectError(error.TypeError, fromNumber(f32, -std.math.inf(f64), true));
    try testing.expectEqual(@as(u32, 0x3f800000), @as(u32, @bitCast(try fromNumber(f32, 1.0000000596046448, true))));
    try testing.expectEqual(@as(u32, 0x3f800002), @as(u32, @bitCast(try fromNumber(f32, 1.0000001788139343, true))));
    try testing.expectEqual(@as(u32, 0x00000001), @as(u32, @bitCast(try fromNumber(f32, 1.401298464324817e-45, true))));
    try testing.expectEqual(@as(u32, 0x00000000), @as(u32, @bitCast(try fromNumber(f32, 7.006492321624085e-46, true))));
    try testing.expectEqual(@as(u32, 0x80000000), @as(u32, @bitCast(try fromNumber(f32, -7.006492321624085e-46, true))));
    try testing.expectEqual(@as(u32, 0x00800000), @as(u32, @bitCast(try fromNumber(f32, 1.1754943508222875e-38, true))));
    try testing.expectEqual(@as(u32, 0x00400000), @as(u32, @bitCast(try fromNumber(f32, 5.877471754111438e-39, true))));
    try testing.expectEqual(@as(u32, 0x7f7fffff), @as(u32, @bitCast(try fromNumber(f32, 3.4028234663852886e+38, true))));
    try testing.expectError(error.TypeError, fromNumber(f32, 3.4028235677973366e+38, true));
    try testing.expectError(error.TypeError, fromNumber(f32, 1e+39, true));
    try testing.expectError(error.TypeError, fromNumber(f32, -1e+39, true));
    try testing.expectError(error.TypeError, fromNumber(f32, 1.7976931348623157e+308, true));
    try testing.expectEqual(@as(u32, 0x00000000), @as(u32, @bitCast(try fromNumber(f32, 5e-324, true))));
    try testing.expectEqual(@as(u32, 0x80000000), @as(u32, @bitCast(try fromNumber(f32, -5e-324, true))));
    try testing.expectEqual(@as(u32, 0x5a000000), @as(u32, @bitCast(try fromNumber(f32, 9007199254740991.0, true))));
    try testing.expectEqual(@as(u32, 0x00000000), @as(u32, @bitCast(try fromNumber(f32, 0.0, false))));
    try testing.expectEqual(@as(u32, 0x80000000), @as(u32, @bitCast(try fromNumber(f32, -0.0, false))));
    try testing.expectEqual(@as(u32, 0x3f800000), @as(u32, @bitCast(try fromNumber(f32, 1.0, false))));
    try testing.expectEqual(@as(u32, 0xbf800000), @as(u32, @bitCast(try fromNumber(f32, -1.0, false))));
    try testing.expectEqual(@as(u32, 0x3dcccccd), @as(u32, @bitCast(try fromNumber(f32, 0.1, false))));
    try testing.expectEqual(@as(u32, 0xbdcccccd), @as(u32, @bitCast(try fromNumber(f32, -0.1, false))));
    try testing.expect(std.math.isNan(try fromNumber(f32, std.math.nan(f64), false)));
    try testing.expectEqual(@as(u32, 0x7f800000), @as(u32, @bitCast(try fromNumber(f32, std.math.inf(f64), false))));
    try testing.expectEqual(@as(u32, 0xff800000), @as(u32, @bitCast(try fromNumber(f32, -std.math.inf(f64), false))));
    try testing.expectEqual(@as(u32, 0x3f800000), @as(u32, @bitCast(try fromNumber(f32, 1.0000000596046448, false))));
    try testing.expectEqual(@as(u32, 0x3f800002), @as(u32, @bitCast(try fromNumber(f32, 1.0000001788139343, false))));
    try testing.expectEqual(@as(u32, 0x00000001), @as(u32, @bitCast(try fromNumber(f32, 1.401298464324817e-45, false))));
    try testing.expectEqual(@as(u32, 0x00000000), @as(u32, @bitCast(try fromNumber(f32, 7.006492321624085e-46, false))));
    try testing.expectEqual(@as(u32, 0x80000000), @as(u32, @bitCast(try fromNumber(f32, -7.006492321624085e-46, false))));
    try testing.expectEqual(@as(u32, 0x00800000), @as(u32, @bitCast(try fromNumber(f32, 1.1754943508222875e-38, false))));
    try testing.expectEqual(@as(u32, 0x00400000), @as(u32, @bitCast(try fromNumber(f32, 5.877471754111438e-39, false))));
    try testing.expectEqual(@as(u32, 0x7f7fffff), @as(u32, @bitCast(try fromNumber(f32, 3.4028234663852886e+38, false))));
    try testing.expectEqual(@as(u32, 0x7f800000), @as(u32, @bitCast(try fromNumber(f32, 3.4028235677973366e+38, false))));
    try testing.expectEqual(@as(u32, 0x7f800000), @as(u32, @bitCast(try fromNumber(f32, 1e+39, false))));
    try testing.expectEqual(@as(u32, 0xff800000), @as(u32, @bitCast(try fromNumber(f32, -1e+39, false))));
    try testing.expectEqual(@as(u32, 0x7f800000), @as(u32, @bitCast(try fromNumber(f32, 1.7976931348623157e+308, false))));
    try testing.expectEqual(@as(u32, 0x00000000), @as(u32, @bitCast(try fromNumber(f32, 5e-324, false))));
    try testing.expectEqual(@as(u32, 0x80000000), @as(u32, @bitCast(try fromNumber(f32, -5e-324, false))));
    try testing.expectEqual(@as(u32, 0x5a000000), @as(u32, @bitCast(try fromNumber(f32, 9007199254740991.0, false))));
    try testing.expectEqual(@as(u64, 0x0000000000000000), @as(u64, @bitCast(try fromNumber(f64, 0.0, true))));
    try testing.expectEqual(@as(u64, 0x8000000000000000), @as(u64, @bitCast(try fromNumber(f64, -0.0, true))));
    try testing.expectEqual(@as(u64, 0x3ff0000000000000), @as(u64, @bitCast(try fromNumber(f64, 1.0, true))));
    try testing.expectEqual(@as(u64, 0xbff0000000000000), @as(u64, @bitCast(try fromNumber(f64, -1.0, true))));
    try testing.expectEqual(@as(u64, 0x3fb999999999999a), @as(u64, @bitCast(try fromNumber(f64, 0.1, true))));
    try testing.expectEqual(@as(u64, 0xbfb999999999999a), @as(u64, @bitCast(try fromNumber(f64, -0.1, true))));
    try testing.expectError(error.TypeError, fromNumber(f64, std.math.nan(f64), true));
    try testing.expectError(error.TypeError, fromNumber(f64, std.math.inf(f64), true));
    try testing.expectError(error.TypeError, fromNumber(f64, -std.math.inf(f64), true));
    try testing.expectEqual(@as(u64, 0x3ff0000010000000), @as(u64, @bitCast(try fromNumber(f64, 1.0000000596046448, true))));
    try testing.expectEqual(@as(u64, 0x3ff0000030000000), @as(u64, @bitCast(try fromNumber(f64, 1.0000001788139343, true))));
    try testing.expectEqual(@as(u64, 0x36a0000000000000), @as(u64, @bitCast(try fromNumber(f64, 1.401298464324817e-45, true))));
    try testing.expectEqual(@as(u64, 0x3690000000000000), @as(u64, @bitCast(try fromNumber(f64, 7.006492321624085e-46, true))));
    try testing.expectEqual(@as(u64, 0xb690000000000000), @as(u64, @bitCast(try fromNumber(f64, -7.006492321624085e-46, true))));
    try testing.expectEqual(@as(u64, 0x3810000000000000), @as(u64, @bitCast(try fromNumber(f64, 1.1754943508222875e-38, true))));
    try testing.expectEqual(@as(u64, 0x3800000000000000), @as(u64, @bitCast(try fromNumber(f64, 5.877471754111438e-39, true))));
    try testing.expectEqual(@as(u64, 0x47efffffe0000000), @as(u64, @bitCast(try fromNumber(f64, 3.4028234663852886e+38, true))));
    try testing.expectEqual(@as(u64, 0x47effffff0000000), @as(u64, @bitCast(try fromNumber(f64, 3.4028235677973366e+38, true))));
    try testing.expectEqual(@as(u64, 0x48078287f49c4a1d), @as(u64, @bitCast(try fromNumber(f64, 1e+39, true))));
    try testing.expectEqual(@as(u64, 0xc8078287f49c4a1d), @as(u64, @bitCast(try fromNumber(f64, -1e+39, true))));
    try testing.expectEqual(@as(u64, 0x7fefffffffffffff), @as(u64, @bitCast(try fromNumber(f64, 1.7976931348623157e+308, true))));
    try testing.expectEqual(@as(u64, 0x0000000000000001), @as(u64, @bitCast(try fromNumber(f64, 5e-324, true))));
    try testing.expectEqual(@as(u64, 0x8000000000000001), @as(u64, @bitCast(try fromNumber(f64, -5e-324, true))));
    try testing.expectEqual(@as(u64, 0x433fffffffffffff), @as(u64, @bitCast(try fromNumber(f64, 9007199254740991.0, true))));
    try testing.expectEqual(@as(u64, 0x0000000000000000), @as(u64, @bitCast(try fromNumber(f64, 0.0, false))));
    try testing.expectEqual(@as(u64, 0x8000000000000000), @as(u64, @bitCast(try fromNumber(f64, -0.0, false))));
    try testing.expectEqual(@as(u64, 0x3ff0000000000000), @as(u64, @bitCast(try fromNumber(f64, 1.0, false))));
    try testing.expectEqual(@as(u64, 0xbff0000000000000), @as(u64, @bitCast(try fromNumber(f64, -1.0, false))));
    try testing.expectEqual(@as(u64, 0x3fb999999999999a), @as(u64, @bitCast(try fromNumber(f64, 0.1, false))));
    try testing.expectEqual(@as(u64, 0xbfb999999999999a), @as(u64, @bitCast(try fromNumber(f64, -0.1, false))));
    try testing.expect(std.math.isNan(try fromNumber(f64, std.math.nan(f64), false)));
    try testing.expectEqual(@as(u64, 0x7ff0000000000000), @as(u64, @bitCast(try fromNumber(f64, std.math.inf(f64), false))));
    try testing.expectEqual(@as(u64, 0xfff0000000000000), @as(u64, @bitCast(try fromNumber(f64, -std.math.inf(f64), false))));
    try testing.expectEqual(@as(u64, 0x3ff0000010000000), @as(u64, @bitCast(try fromNumber(f64, 1.0000000596046448, false))));
    try testing.expectEqual(@as(u64, 0x3ff0000030000000), @as(u64, @bitCast(try fromNumber(f64, 1.0000001788139343, false))));
    try testing.expectEqual(@as(u64, 0x36a0000000000000), @as(u64, @bitCast(try fromNumber(f64, 1.401298464324817e-45, false))));
    try testing.expectEqual(@as(u64, 0x3690000000000000), @as(u64, @bitCast(try fromNumber(f64, 7.006492321624085e-46, false))));
    try testing.expectEqual(@as(u64, 0xb690000000000000), @as(u64, @bitCast(try fromNumber(f64, -7.006492321624085e-46, false))));
    try testing.expectEqual(@as(u64, 0x3810000000000000), @as(u64, @bitCast(try fromNumber(f64, 1.1754943508222875e-38, false))));
    try testing.expectEqual(@as(u64, 0x3800000000000000), @as(u64, @bitCast(try fromNumber(f64, 5.877471754111438e-39, false))));
    try testing.expectEqual(@as(u64, 0x47efffffe0000000), @as(u64, @bitCast(try fromNumber(f64, 3.4028234663852886e+38, false))));
    try testing.expectEqual(@as(u64, 0x47effffff0000000), @as(u64, @bitCast(try fromNumber(f64, 3.4028235677973366e+38, false))));
    try testing.expectEqual(@as(u64, 0x48078287f49c4a1d), @as(u64, @bitCast(try fromNumber(f64, 1e+39, false))));
    try testing.expectEqual(@as(u64, 0xc8078287f49c4a1d), @as(u64, @bitCast(try fromNumber(f64, -1e+39, false))));
    try testing.expectEqual(@as(u64, 0x7fefffffffffffff), @as(u64, @bitCast(try fromNumber(f64, 1.7976931348623157e+308, false))));
    try testing.expectEqual(@as(u64, 0x0000000000000001), @as(u64, @bitCast(try fromNumber(f64, 5e-324, false))));
    try testing.expectEqual(@as(u64, 0x8000000000000001), @as(u64, @bitCast(try fromNumber(f64, -5e-324, false))));
    try testing.expectEqual(@as(u64, 0x433fffffffffffff), @as(u64, @bitCast(try fromNumber(f64, 9007199254740991.0, false))));
}
