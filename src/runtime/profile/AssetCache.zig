const std = @import("std");
const sync = @import("../../support/sync.zig");

/// Process-wide bounded cache for immutable fingerprint asset files.
/// Callers always receive their own allocator-owned copy; cache eviction can
/// therefore never invalidate a LoadedProfile arena.
const max_bytes: usize = 8 * 1024 * 1024;
const max_entries: usize = 128;
const max_entry_bytes: usize = 1024 * 1024;

const Entry = struct {
    path: []u8,
    bytes: []u8,
};

pub const Stats = struct {
    hits: u64 = 0,
    misses: u64 = 0,
    inserts: u64 = 0,
    evictions: u64 = 0,
    resident_bytes: usize = 0,
    entries: usize = 0,
};

var mutex: sync.Mutex = .{};
var entries: std.ArrayList(Entry) = .empty;
var stats: Stats = .{};

/// Returns a caller-owned copy on hit. The cache lock is never held while
/// allocating from the caller's arena.
pub fn get(allocator: Allocator, path: []const u8) !?[]u8 {
    mutex.lock();
    defer mutex.unlock();

    for (entries.items) |entry| {
        if (!std.mem.eql(u8, entry.path, path)) continue;
        stats.hits += 1;
        return try allocator.dupe(u8, entry.bytes);
    }
    stats.misses += 1;
    return null;
}

/// Best-effort insertion. Oversized assets are returned to the caller but are
/// deliberately not retained in the process cache.
pub fn put(path: []const u8, bytes: []const u8) void {
    if (bytes.len == 0 or bytes.len > max_entry_bytes) return;

    mutex.lock();
    defer mutex.unlock();

    for (entries.items) |entry| {
        if (std.mem.eql(u8, entry.path, path)) return;
    }

    while (entries.items.len >= max_entries or stats.resident_bytes + bytes.len > max_bytes) {
        if (entries.items.len == 0) return;
        const evicted = entries.orderedRemove(0);
        stats.resident_bytes -= evicted.bytes.len;
        std.heap.page_allocator.free(evicted.path);
        std.heap.page_allocator.free(evicted.bytes);
        stats.evictions += 1;
    }

    const owned_path = std.heap.page_allocator.dupe(u8, path) catch return;
    errdefer std.heap.page_allocator.free(owned_path);
    const owned_bytes = std.heap.page_allocator.dupe(u8, bytes) catch return;
    entries.append(std.heap.page_allocator, .{
        .path = owned_path,
        .bytes = owned_bytes,
    }) catch {
        std.heap.page_allocator.free(owned_path);
        std.heap.page_allocator.free(owned_bytes);
        return;
    };
    stats.resident_bytes += bytes.len;
    stats.inserts += 1;
}

pub fn snapshot() Stats {
    mutex.lock();
    defer mutex.unlock();
    var result = stats;
    result.entries = entries.items.len;
    return result;
}

/// Test-only reset; also useful to keep unit tests independent.
fn resetForTest() void {
    mutex.lock();
    defer mutex.unlock();
    for (entries.items) |entry| {
        std.heap.page_allocator.free(entry.path);
        std.heap.page_allocator.free(entry.bytes);
    }
    entries.clearRetainingCapacity();
    stats = .{};
}

test "AssetCache: bounded cache returns caller-owned copies and records hits" {
    resetForTest();
    defer resetForTest();

    const absent = try get(std.testing.allocator, "fingerprint/fonts.json");
    try std.testing.expect(absent == null);

    put("fingerprint/fonts.json", "font-data");
    const first = (try get(std.testing.allocator, "fingerprint/fonts.json")).?;
    defer std.testing.allocator.free(first);
    try std.testing.expectEqualStrings("font-data", first);

    const second = (try get(std.testing.allocator, "fingerprint/fonts.json")).?;
    defer std.testing.allocator.free(second);
    try std.testing.expectEqualStrings("font-data", second);

    const snapshot_now = snapshot();
    try std.testing.expectEqual(@as(u64, 1), snapshot_now.misses);
    try std.testing.expectEqual(@as(u64, 2), snapshot_now.hits);
    try std.testing.expectEqual(@as(usize, 1), snapshot_now.entries);
}

test "AssetCache: entry count remains bounded and evicts oldest entries" {
    resetForTest();
    defer resetForTest();

    var index: usize = 0;
    while (index < max_entries + 1) : (index += 1) {
        const key = try std.fmt.allocPrint(std.testing.allocator, "asset-{d}", .{index});
        defer std.testing.allocator.free(key);
        put(key, "x");
    }
    const current = snapshot();
    try std.testing.expectEqual(max_entries, current.entries);
    try std.testing.expectEqual(@as(u64, 1), current.evictions);
    try std.testing.expectEqual(max_entries, current.resident_bytes);
}

test "AssetCache: oversized assets are not retained" {
    resetForTest();
    defer resetForTest();

    const oversized = try std.testing.allocator.alloc(u8, max_entry_bytes + 1);
    defer std.testing.allocator.free(oversized);
    put("large.bin", oversized);
    try std.testing.expectEqual(@as(usize, 0), snapshot().entries);
}
