const std = @import("std");

/// Recycled byte blocks for data that only lives until it is handed on, such as
/// a network chunk waiting to be copied into a JS value.
///
/// Blocks come from the caller's arena and go back to a free list on release,
/// so the arena grows to the peak held at one time, not to the sum of all that
/// passed through. Nothing has to be released before the arena is destroyed.
const BytePool = @This();

const min_shift = 6;
const max_shift = 31;

free: [max_shift - min_shift + 1]?*Node = @splat(null),

const Node = struct { next: ?*Node };

fn classOf(len: usize) usize {
    return @max(std.math.log2_int_ceil(usize, len), min_shift) - min_shift;
}

/// A copy of `bytes`. Every call on one pool must pass the same arena.
pub fn dupe(self: *BytePool, arena: std.mem.Allocator, bytes: []const u8) ![]u8 {
    const copy = try self.alloc(arena, bytes.len);
    @memcpy(copy, bytes);
    return copy;
}

/// An uninitialized block of `len` bytes, under the same rules as dupe.
pub fn alloc(self: *BytePool, arena: std.mem.Allocator, len: usize) ![]u8 {
    if (len == 0) return &.{};
    if (len > 1 << max_shift) return error.OutOfMemory;

    const class = classOf(len);
    const block: [*]u8 = if (self.free[class]) |node| blk: {
        self.free[class] = node.next;
        break :blk @ptrCast(node);
    } else (try arena.alignedAlloc(u8, .of(Node), @as(usize, 1) << @intCast(class + min_shift))).ptr;

    return block[0..len];
}

/// `bytes` must be a whole slice returned by dupe or alloc, released once.
pub fn release(self: *BytePool, bytes: []const u8) void {
    if (bytes.len == 0) return;
    const class = classOf(bytes.len);
    const node: *Node = @ptrCast(@alignCast(@constCast(bytes.ptr)));
    node.next = self.free[class];
    self.free[class] = node;
}

test "BytePool: released blocks are reused within their size class" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    var pool: BytePool = .{};

    const first = try pool.dupe(arena.allocator(), &@as([100]u8, @splat('a')));
    const other = try pool.dupe(arena.allocator(), &@as([100]u8, @splat('b')));
    try std.testing.expect(first.ptr != other.ptr);

    pool.release(first);
    // 100 and 128 bytes share a class; 129 does not.
    const larger = try pool.dupe(arena.allocator(), &@as([129]u8, @splat('c')));
    try std.testing.expect(larger.ptr != first.ptr);
    const again = try pool.dupe(arena.allocator(), &@as([128]u8, @splat('d')));
    try std.testing.expectEqual(first.ptr, again.ptr);
    try std.testing.expectEqualStrings(&@as([128]u8, @splat('d')), again);
    try std.testing.expectEqualStrings(&@as([100]u8, @splat('b')), other);

    try std.testing.expectEqual(0, (try pool.dupe(arena.allocator(), "")).len);
}
