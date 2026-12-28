// IndexedDB keys, independent of any JavaScript realm.
// https://w3c.github.io/IndexedDB/#key-construct

const std = @import("std");
const Allocator = std.mem.Allocator;

/// Declaration order is the sort order between key types.
pub const Key = union(enum) {
    number: f64,
    date: f64,
    string: []const u8,
    binary: []const u8,
    array: []const Key,

    pub fn clone(self: Key, allocator: Allocator) Allocator.Error!Key {
        return switch (self) {
            .number, .date => self,
            .string => |s| .{ .string = try allocator.dupe(u8, s) },
            .binary => |b| .{ .binary = try allocator.dupe(u8, b) },
            .array => |items| blk: {
                const copy = try allocator.alloc(Key, items.len);
                var done: usize = 0;
                errdefer {
                    for (copy[0..done]) |item| item.free(allocator);
                    allocator.free(copy);
                }
                while (done < items.len) : (done += 1) copy[done] = try items[done].clone(allocator);
                break :blk .{ .array = copy };
            },
        };
    }

    pub fn free(self: Key, allocator: Allocator) void {
        switch (self) {
            .number, .date => {},
            .string => |s| allocator.free(s),
            .binary => |b| allocator.free(b),
            .array => |items| {
                for (items) |item| item.free(allocator);
                allocator.free(items);
            },
        }
    }

    pub fn order(a: Key, b: Key) std.math.Order {
        const ta = @backingInt(std.meta.activeTag(a));
        const tb = @backingInt(std.meta.activeTag(b));
        if (ta != tb) return std.math.order(ta, tb);
        return switch (a) {
            .number => |v| std.math.order(v, b.number),
            .date => |v| std.math.order(v, b.date),
            .string => |v| orderUtf16(v, b.string),
            .binary => |v| std.mem.order(u8, v, b.binary),
            .array => |v| blk: {
                const other = b.array;
                for (v[0..@min(v.len, other.len)], other[0..@min(v.len, other.len)]) |x, y| {
                    const result = x.order(y);
                    if (result != .eq) break :blk result;
                }
                break :blk std.math.order(v.len, other.len);
            },
        };
    }

    pub fn eql(a: Key, b: Key) bool {
        return a.order(b) == .eq;
    }
};

/// Strings sort by UTF-16 code unit. That differs from UTF-8 byte order only
/// between U+E000..U+FFFF and the supplementary planes (surrogate pairs).
fn orderUtf16(a: []const u8, b: []const u8) std.math.Order {
    var i: usize = 0;
    const shared = @min(a.len, b.len);
    while (i < shared and a[i] == b[i]) i += 1;
    if (i == shared) return std.math.order(a.len, b.len);
    // Back up to the start of the differing code point.
    while (i > 0 and (a[i] & 0xC0) == 0x80) i -= 1;
    return std.math.order(weight(a[i..]), weight(b[i..]));
}

fn weight(bytes: []const u8) u32 {
    const length = std.unicode.utf8ByteSequenceLength(bytes[0]) catch return bytes[0];
    if (length > bytes.len) return bytes[0];
    const code_point: u32 = std.unicode.wtf8Decode(bytes[0..length]) catch return bytes[0];
    return if (code_point >= 0xE000 and code_point <= 0xFFFF) code_point + 0x200000 else code_point;
}

pub const Range = struct {
    lower: ?Key = null,
    upper: ?Key = null,
    lower_open: bool = false,
    upper_open: bool = false,

    pub fn only(key: Key) Range {
        return .{ .lower = key, .upper = key };
    }

    pub fn belowLower(self: Range, key: Key) bool {
        const lower = self.lower orelse return false;
        const result = key.order(lower);
        return result == .lt or (result == .eq and self.lower_open);
    }

    pub fn aboveUpper(self: Range, key: Key) bool {
        const upper = self.upper orelse return false;
        const result = key.order(upper);
        return result == .gt or (result == .eq and self.upper_open);
    }

    pub fn includes(self: Range, key: Key) bool {
        return !self.belowLower(key) and !self.aboveUpper(key);
    }

    pub fn clone(self: Range, allocator: Allocator) Allocator.Error!Range {
        var copy = self;
        copy.lower = if (self.lower) |key| try key.clone(allocator) else null;
        errdefer if (copy.lower) |key| key.free(allocator);
        copy.upper = if (self.upper) |key| try key.clone(allocator) else null;
        return copy;
    }

    pub fn free(self: Range, allocator: Allocator) void {
        if (self.lower) |key| key.free(allocator);
        if (self.upper) |key| key.free(allocator);
    }
};

const testing = std.testing;

test "idb.Key: ordering across and within types" {
    const number: Key = .{ .number = 1e300 };
    const date: Key = .{ .date = 0 };
    const string: Key = .{ .string = "a" };
    const binary: Key = .{ .binary = "a" };
    const array: Key = .{ .array = &.{} };
    try testing.expectEqual(.lt, number.order(date));
    try testing.expectEqual(.lt, date.order(string));
    try testing.expectEqual(.lt, string.order(binary));
    try testing.expectEqual(.lt, binary.order(array));

    const low: Key = .{ .number = 2 };
    const high: Key = .{ .number = 10 };
    try testing.expectEqual(.lt, low.order(high));

    // U+FF61 sorts after the surrogate pair of U+1F600 in UTF-16.
    const bmp: Key = .{ .string = "\u{FF61}" };
    const supplementary: Key = .{ .string = "\u{1F600}" };
    try testing.expectEqual(.gt, bmp.order(supplementary));
}

test "idb.Key: range bounds" {
    const range: Range = .{ .lower = .{ .number = 1 }, .upper = .{ .number = 3 }, .lower_open = true };
    try testing.expect(!range.includes(.{ .number = 1 }));
    try testing.expect(range.includes(.{ .number = 3 }));
    try testing.expect(!range.includes(.{ .number = 4 }));
}
