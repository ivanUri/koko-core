const std = @import("std");

pub fn comptimeRepeat(comptime value: []const u8, comptime count: usize) [value.len * count]u8 {
    var result: [value.len * count]u8 = undefined;
    inline for (0..count) |i| {
        @memcpy(result[i * value.len .. (i + 1) * value.len], value);
    }
    return result;
}

pub fn repeat(allocator: std.mem.Allocator, value: []const u8, count: usize) ![]u8 {
    const len = try std.math.mul(usize, value.len, count);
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
