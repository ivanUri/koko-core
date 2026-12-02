const std = @import("std");

pub fn comptimeRepeat(comptime value: []const u8, comptime count: usize) [value.len * count]u8 {
    var result: [value.len * count]u8 = undefined;
    inline for (0..count) |i| {
        @memcpy(result[i * value.len .. (i + 1) * value.len], value);
    }
    return result;
}

pub fn repeat(allocator: std.mem.Allocator, value: []const u8, count: usize) ![]u8 {
    const result = try allocator.alloc(u8, value.len * count);
    for (0..count) |i| {
        @memcpy(result[i * value.len .. (i + 1) * value.len], value);
    }
    return result;
}
