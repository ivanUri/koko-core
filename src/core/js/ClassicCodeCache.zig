//! Bounded isolate-local classic script compiled-data cache. Stores bytes only;
//! the V8 version and flags cannot change within this isolate's lifetime.
const std = @import("std");
const Cache = @This();
const Allocator = std.mem.Allocator;
pub const Key = [64]u8;
pub const min_source_bytes = 16 * 1024;
pub const max_source_bytes = 2 * 1024 * 1024;
const max_entry_bytes = 1024 * 1024;
const max_bytes = 8 * 1024 * 1024;
const max_entries = 32;

const Entry = struct { key: Key, bytes: []u8 };
entries: std.ArrayList(Entry) = .empty,
bytes: usize = 0,

pub fn key(source: []const u8, name: []const u8) Key {
    var out: Key = undefined;
    std.crypto.hash.sha2.Sha256.hash(source, out[0..32], .{});
    std.crypto.hash.sha2.Sha256.hash(name, out[32..64], .{});
    return out;
}

pub fn get(self: *Cache, id: Key) ?[]const u8 {
    for (self.entries.items, 0..) |entry, i| {
        if (!std.mem.eql(u8, &entry.key, &id)) continue;
        // LRU, oldest first. No allocation when reordering an existing entry.
        _ = self.entries.orderedRemove(i);
        self.entries.appendAssumeCapacity(entry);
        return entry.bytes;
    }
    return null;
}

fn evict(self: *Cache, allocator: Allocator, index: usize) void {
    const entry = self.entries.orderedRemove(index);
    self.bytes -= entry.bytes.len;
    allocator.free(entry.bytes);
}

pub fn remove(self: *Cache, allocator: Allocator, id: Key) void {
    for (self.entries.items, 0..) |entry, i| {
        if (std.mem.eql(u8, &entry.key, &id)) {
            self.evict(allocator, i);
            return;
        }
    }
}

pub fn put(self: *Cache, allocator: Allocator, id: Key, data: []const u8) !void {
    if (data.len == 0 or data.len > max_entry_bytes) return;
    const copy = try allocator.dupe(u8, data);
    errdefer allocator.free(copy);
    self.remove(allocator, id);
    while (self.bytes + data.len > max_bytes or self.entries.items.len >= max_entries) {
        self.evict(allocator, 0);
    }
    try self.entries.append(allocator, .{ .key = id, .bytes = copy });
    self.bytes += copy.len;
}

pub fn deinit(self: *Cache, allocator: Allocator) void {
    for (self.entries.items) |entry| allocator.free(entry.bytes);
    self.entries.deinit(allocator);
    self.* = .{};
}

test "classic cache keys include exact source and script name" {
    const a = key("source", "a.js");
    try std.testing.expect(!std.mem.eql(u8, &a, &key("other", "a.js")));
    try std.testing.expect(!std.mem.eql(u8, &a, &key("source", "b.js")));
}

test "classic cache evicts least recently used and replaces entries" {
    var cache: Cache = .{};
    defer cache.deinit(std.testing.allocator);
    for (0..max_entries) |i| {
        const id = key(std.mem.asBytes(&i), "script");
        try cache.put(std.testing.allocator, id, "old");
    }
    const first: usize = 0;
    const second: usize = 1;
    const first_key = key(std.mem.asBytes(&first), "script");
    const second_key = key(std.mem.asBytes(&second), "script");
    try std.testing.expectEqualStrings("old", cache.get(first_key).?);
    try cache.put(std.testing.allocator, key("new", "script"), "new");
    try std.testing.expect(cache.get(second_key) == null);
    try cache.put(std.testing.allocator, first_key, "replacement");
    try std.testing.expectEqualStrings("replacement", cache.get(first_key).?);
    try std.testing.expect(cache.entries.items.len <= max_entries);
}
