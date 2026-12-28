// In-memory backing store for the origin private file system.
// https://fs.spec.whatwg.org/
//
// Entries are addressed by path ("" is the root, "a/b" a child), never by
// pointer, so a handle to a removed entry simply stops resolving. Names cannot
// contain '/', which keeps paths unambiguous.

const std = @import("std");
const Allocator = std.mem.Allocator;

const Store = @This();

pub const Kind = enum { file, directory };

pub const Error = error{
    NotFound,
    TypeMismatch,
    InvalidModification,
    NoModificationAllowed,
    QuotaExceeded,
    InvalidName,
    OutOfMemory,
};

/// Bytes of file content one origin may hold.
pub const quota: usize = 1024 * 1024 * 1024;

pub const Entry = struct {
    kind: Kind,
    data: []u8 = &.{},
    last_modified: u64 = 0,
    /// Open writable streams. A file being written cannot be removed.
    writers: u32 = 0,
};

pub const Child = struct { name: []const u8, kind: Kind };

/// Keys and file contents are owned by `allocator`. The root is implicit.
entries: std.StringHashMapUnmanaged(Entry) = .{},
allocator: Allocator,
usage: usize = 0,

pub fn deinit(self: *Store) void {
    var it = self.entries.iterator();
    while (it.next()) |kv| {
        self.allocator.free(kv.value_ptr.data);
        self.allocator.free(kv.key_ptr.*);
    }
    self.entries.deinit(self.allocator);
}

pub fn validName(name: []const u8) bool {
    if (name.len == 0 or std.mem.eql(u8, name, ".") or std.mem.eql(u8, name, "..")) return false;
    return std.mem.indexOfAny(u8, name, "/\\") == null;
}

fn kindOf(self: *const Store, path: []const u8) ?Kind {
    if (path.len == 0) return .directory;
    const entry = self.entries.get(path) orelse return null;
    return entry.kind;
}

pub fn expect(self: *const Store, path: []const u8, kind: Kind) Error!void {
    const actual = self.kindOf(path) orelse return error.NotFound;
    if (actual != kind) return error.TypeMismatch;
}

pub fn file(self: *Store, path: []const u8) Error!*Entry {
    const entry = self.entries.getPtr(path) orelse return error.NotFound;
    if (entry.kind != .file) return error.TypeMismatch;
    return entry;
}

/// Path of `name` inside the directory `parent`, creating the entry if asked.
/// The returned path is allocated from `arena`.
pub fn child(self: *Store, arena: Allocator, parent: []const u8, name: []const u8, kind: Kind, create: bool) Error![]const u8 {
    if (!validName(name)) return error.InvalidName;
    try self.expect(parent, .directory);

    const path = if (parent.len == 0)
        try arena.dupe(u8, name)
    else
        try std.fmt.allocPrint(arena, "{s}/{s}", .{ parent, name });

    if (self.kindOf(path)) |actual| {
        if (actual != kind) return error.TypeMismatch;
        return path;
    }
    if (!create) return error.NotFound;

    try self.entries.ensureUnusedCapacity(self.allocator, 1);
    const key = try self.allocator.dupe(u8, path);
    self.entries.putAssumeCapacity(key, .{ .kind = kind });
    return path;
}

fn isInside(path: []const u8, directory: []const u8) bool {
    if (directory.len == 0) return path.len > 0;
    return path.len > directory.len and path[directory.len] == '/' and std.mem.startsWith(u8, path, directory);
}

/// Immediate children of `parent`, sorted by name. Names borrow from the store
/// keys and are copied into `arena`.
pub fn children(self: *const Store, arena: Allocator, parent: []const u8) Error![]Child {
    try self.expect(parent, .directory);

    var list: std.ArrayList(Child) = .empty;
    var it = self.entries.iterator();
    while (it.next()) |kv| {
        const path = kv.key_ptr.*;
        if (!isInside(path, parent)) continue;
        const name = if (parent.len == 0) path else path[parent.len + 1 ..];
        if (std.mem.indexOfScalar(u8, name, '/') != null) continue;
        try list.append(arena, .{ .name = try arena.dupe(u8, name), .kind = kv.value_ptr.kind });
    }

    std.mem.sort(Child, list.items, {}, struct {
        fn lessThan(_: void, a: Child, b: Child) bool {
            return std.mem.lessThan(u8, a.name, b.name);
        }
    }.lessThan);
    return list.items;
}

/// Remove `name` from `parent`. Nothing is removed unless everything can be.
pub fn remove(self: *Store, arena: Allocator, parent: []const u8, name: []const u8, recursive: bool) Error!void {
    if (!validName(name)) return error.InvalidName;
    try self.expect(parent, .directory);

    const path = if (parent.len == 0)
        try arena.dupe(u8, name)
    else
        try std.fmt.allocPrint(arena, "{s}/{s}", .{ parent, name });
    if (self.kindOf(path) == null) return error.NotFound;

    var doomed: std.ArrayList([]const u8) = .empty;
    var it = self.entries.iterator();
    while (it.next()) |kv| {
        const key = kv.key_ptr.*;
        const inside = isInside(key, path);
        if (!inside and !std.mem.eql(u8, key, path)) continue;
        if (inside and !recursive) return error.InvalidModification;
        if (kv.value_ptr.writers > 0) return error.NoModificationAllowed;
        try doomed.append(arena, key);
    }

    for (doomed.items) |key| {
        const removed = self.entries.fetchRemove(key).?;
        self.usage -= removed.value.data.len;
        self.allocator.free(removed.value.data);
        self.allocator.free(removed.key);
    }
}

/// Replace the content of a file.
pub fn commit(self: *Store, path: []const u8, data: []const u8, now: u64) Error!void {
    const entry = try self.file(path);
    const others = self.usage - entry.data.len;
    if (data.len > quota - others) return error.QuotaExceeded;

    const owned = try self.allocator.dupe(u8, data);
    self.allocator.free(entry.data);
    entry.data = owned;
    entry.last_modified = now;
    self.usage = others + owned.len;
}

/// Components leading from `base` to `target`, or null if `target` is not
/// `base` or one of its descendants.
pub fn relative(arena: Allocator, base: []const u8, target: []const u8) !?[]const []const u8 {
    var parts: std.ArrayList([]const u8) = .empty;
    if (std.mem.eql(u8, base, target)) return parts.items;
    if (!isInside(target, base)) return null;

    var it = std.mem.splitScalar(u8, if (base.len == 0) target else target[base.len + 1 ..], '/');
    while (it.next()) |part| try parts.append(arena, part);
    return parts.items;
}

/// One store per origin. Lives as long as the Session.
pub const Shed = struct {
    origins: std.StringHashMapUnmanaged(*Store) = .{},

    pub fn get(self: *Shed, allocator: Allocator, origin: []const u8) !*Store {
        if (self.origins.get(origin)) |store| return store;

        try self.origins.ensureUnusedCapacity(allocator, 1);
        const key = try allocator.dupe(u8, origin);
        errdefer allocator.free(key);
        const store = try allocator.create(Store);
        store.* = .{ .allocator = allocator };
        self.origins.putAssumeCapacity(key, store);
        return store;
    }

    pub fn deinit(self: *Shed, allocator: Allocator) void {
        var it = self.origins.iterator();
        while (it.next()) |kv| {
            kv.value_ptr.*.deinit();
            allocator.destroy(kv.value_ptr.*);
            allocator.free(kv.key_ptr.*);
        }
        self.origins.deinit(allocator);
        self.origins = .{};
    }
};

test "fs.Store: lookup, listing and removal" {
    var arena_instance = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_instance.deinit();
    const arena = arena_instance.allocator();

    var store: Store = .{ .allocator = std.testing.allocator };
    defer store.deinit();

    try std.testing.expectError(error.NotFound, store.child(arena, "", "d", .directory, false));
    const dir = try store.child(arena, "", "d", .directory, true);
    const path = try store.child(arena, dir, "f", .file, true);
    try std.testing.expectError(error.TypeMismatch, store.child(arena, "", "d", .file, true));
    try std.testing.expectError(error.InvalidName, store.child(arena, "", "a/b", .file, true));

    try store.commit(path, "abc", 1);
    try std.testing.expectEqual(@as(usize, 3), store.usage);
    try std.testing.expectEqual(@as(usize, 1), (try store.children(arena, "")).len);
    try std.testing.expectEqual(@as(usize, 2), (try relative(arena, "", path)).?.len);
    try std.testing.expect((try relative(arena, path, dir)) == null);

    try std.testing.expectError(error.InvalidModification, store.remove(arena, "", "d", false));
    (try store.file(path)).writers = 1;
    try std.testing.expectError(error.NoModificationAllowed, store.remove(arena, "", "d", true));
    (try store.file(path)).writers = 0;
    try store.remove(arena, "", "d", true);
    try std.testing.expectEqual(@as(usize, 0), store.usage);
    try std.testing.expectError(error.NotFound, store.expect(path, .file));
}
