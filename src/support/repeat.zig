const std = @import("std");

pub fn comptimeRepeat(comptime value: []const u8, comptime count: usize) [value.len * count]u8 {
    // Materialize the fixture at comptime without unrolling thousands of
    // iterations into the caller. Doubling the filled prefix takes O(log count)
    // copies, and a single-byte pattern needs only a splat.
    return comptime blk: {
        const len = value.len * count;
        var result: [len]u8 = undefined;
        if (len == 0) break :blk result;
        if (value.len == 1) break :blk @as([len]u8, @splat(value[0]));
        @memcpy(result[0..value.len], value);
        var filled = value.len;
        while (filled < len) {
            const n = @min(filled, len - filled);
            @memcpy(result[filled..][0..n], result[0..n]);
            filled += n;
        }
        break :blk result;
    };
}

pub fn repeat(allocator: std.mem.Allocator, value: []const u8, count: usize) ![]u8 {
    const len, const overflow = @mulWithOverflow(value.len, count);
    if (overflow != 0) return error.Overflow;
    const result = try allocator.alloc(u8, len);
    if (len == 0) return result;
    for (0..count) |i| {
        @memcpy(result[i * value.len .. (i + 1) * value.len], value);
    }
    return result;
}

test "repeat handles empty and overflow" {
    const allocator = std.testing.allocator;
    const empty = try repeat(allocator, "", std.math.maxInt(usize));
    defer allocator.free(empty);
    try std.testing.expectEqual(@as(usize, 0), empty.len);
    try std.testing.expectError(error.Overflow, repeat(allocator, "ab", std.math.maxInt(usize)));
}

test "comptimeRepeat handles large and non-power-of-two patterns" {
    const bytes = comptimeRepeat("v", 4097);
    try std.testing.expectEqual(@as(usize, 4097), bytes.len);
    for (bytes) |byte| try std.testing.expectEqual(@as(u8, 'v'), byte);
    try std.testing.expectEqualStrings("abcabcabc", &comptimeRepeat("abc", 3));
    try std.testing.expectEqualStrings("", &comptimeRepeat("abc", 0));
    try std.testing.expectEqualStrings("", &comptimeRepeat("", 4097));
    const repeated = comptimeRepeat("1234", 999);
    for (0..999) |i| try std.testing.expectEqualStrings("1234", repeated[i * 4 ..][0..4]);
}
