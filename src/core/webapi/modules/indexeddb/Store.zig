// In-memory IndexedDB storage, one namespace per origin. It holds only plain
// data (keys and serialized values), so every document and worker of an origin
// reads the same databases whatever realm it runs in.
//
// Ownership: everything here belongs to the Shed's allocator. Object stores and
// indexes are never freed before the Shed, because script wrappers may still
// point at a deleted one; only their contents are released.
//
// Writes are applied immediately and recorded in an Undo log. The transaction
// scheduler (idb.zig) never runs two overlapping writers, so rolling the log
// back restores exactly what the transaction changed.

const std = @import("std");
const idb = @import("idb.zig");
const key_types = @import("Key.zig");

const Key = key_types.Key;
const Range = key_types.Range;
const Allocator = std.mem.Allocator;

pub const KeyPath = union(enum) {
    string: []const u8,
    compound: []const []const u8,

    pub fn clone(self: KeyPath, allocator: Allocator) !KeyPath {
        return switch (self) {
            .string => |path| .{ .string = try allocator.dupe(u8, path) },
            .compound => |paths| blk: {
                const copy = try allocator.alloc([]const u8, paths.len);
                for (paths, copy) |path, *out| out.* = try allocator.dupe(u8, path);
                break :blk .{ .compound = copy };
            },
        };
    }

    fn free(self: KeyPath, allocator: Allocator) void {
        switch (self) {
            .string => |path| allocator.free(path),
            .compound => |paths| {
                for (paths) |path| allocator.free(path);
                allocator.free(paths);
            },
        }
    }
};

pub const Record = struct {
    key: Key,
    value: []const u8,

    fn free(self: Record, allocator: Allocator) void {
        self.key.free(allocator);
        allocator.free(self.value);
    }
};

pub const IndexEntry = struct {
    key: Key,
    primary: Key,

    fn free(self: IndexEntry, allocator: Allocator) void {
        self.key.free(allocator);
        self.primary.free(allocator);
    }

    fn order(a: IndexEntry, b: IndexEntry) std.math.Order {
        const result = a.key.order(b.key);
        return if (result != .eq) result else a.primary.order(b.primary);
    }
};

pub const Index = struct {
    name: []const u8,
    key_path: KeyPath,
    unique: bool,
    multi_entry: bool,
    deleted: bool = false,
    /// Sorted by (key, primary key).
    entries: std.ArrayList(IndexEntry) = .empty,

    /// Position of the first entry not ordered before (key, primary).
    pub fn lowerBound(self: *const Index, key: Key, primary: ?Key) usize {
        var low: usize = 0;
        var high = self.entries.items.len;
        while (low < high) {
            const middle = low + (high - low) / 2;
            const entry = self.entries.items[middle];
            var result = entry.key.order(key);
            if (result == .eq) {
                if (primary) |value| result = entry.primary.order(value);
            }
            if (result == .lt) low = middle + 1 else high = middle;
        }
        return low;
    }

    /// Whether another record already holds `key`.
    pub fn conflicts(self: *const Index, key: Key, primary: ?Key) bool {
        var i = self.lowerBound(key, null);
        while (i < self.entries.items.len and self.entries.items[i].key.eql(key)) : (i += 1) {
            if (primary == null or !self.entries.items[i].primary.eql(primary.?)) return true;
        }
        return false;
    }

    /// Add one (key, primary) pair. Duplicate pairs (a multiEntry array with a
    /// repeated item) are stored once.
    pub fn insert(self: *Index, allocator: Allocator, key: Key, primary: Key) !void {
        const position = self.lowerBound(key, primary);
        if (position < self.entries.items.len) {
            const existing = self.entries.items[position];
            if (existing.key.eql(key) and existing.primary.eql(primary)) return;
        }
        try self.entries.ensureUnusedCapacity(allocator, 1);
        const key_copy = try key.clone(allocator);
        errdefer key_copy.free(allocator);
        const primary_copy = try primary.clone(allocator);
        self.entries.insertAssumeCapacity(position, .{ .key = key_copy, .primary = primary_copy });
    }

    fn clear(self: *Index, allocator: Allocator) void {
        for (self.entries.items) |entry| entry.free(allocator);
        self.entries.clearRetainingCapacity();
    }
};

pub const ObjectStore = struct {
    name: []const u8,
    key_path: ?KeyPath,
    auto_increment: bool,
    /// The next key the generator hands out.
    generator: u64 = 1,
    deleted: bool = false,
    /// Sorted by key.
    records: std.ArrayList(Record) = .empty,
    /// Deleted indexes stay in the list, flagged.
    indexes: std.ArrayList(*Index) = .empty,

    pub fn lowerBound(self: *const ObjectStore, key: Key) usize {
        var low: usize = 0;
        var high = self.records.items.len;
        while (low < high) {
            const middle = low + (high - low) / 2;
            if (self.records.items[middle].key.order(key) == .lt) low = middle + 1 else high = middle;
        }
        return low;
    }

    pub fn find(self: *const ObjectStore, key: Key) ?usize {
        const position = self.lowerBound(key);
        if (position >= self.records.items.len) return null;
        return if (self.records.items[position].key.eql(key)) position else null;
    }

    pub fn index(self: *const ObjectStore, name: []const u8) ?*Index {
        for (self.indexes.items) |candidate| {
            if (!candidate.deleted and std.mem.eql(u8, candidate.name, name)) return candidate;
        }
        return null;
    }
};

/// One reversible step. Replayed newest first on abort.
pub const Undo = union(enum) {
    added: struct { store: *ObjectStore, key: Key },
    removed: struct { store: *ObjectStore, record: Record, entries: []RemovedEntry },
    generator: struct { store: *ObjectStore, value: u64 },
    created_store: *ObjectStore,
    deleted_store: *ObjectStore,
    renamed_store: struct { store: *ObjectStore, old_name: []const u8 },
    created_index: *Index,
    deleted_index: *Index,
    renamed_index: struct { index: *Index, old_name: []const u8 },
    version: struct { database: *Database, value: u64 },

    pub const RemovedEntry = struct { index: *Index, entry: IndexEntry };
};

pub const UndoLog = struct {
    items: std.ArrayList(Undo) = .empty,

    /// The changes are permanent: release what was kept to reverse them.
    pub fn commit(self: *UndoLog, allocator: Allocator) void {
        for (self.items.items) |step| switch (step) {
            .added => |added| added.key.free(allocator),
            .removed => |removed| {
                removed.record.free(allocator);
                for (removed.entries) |item| item.entry.free(allocator);
                allocator.free(removed.entries);
            },
            .deleted_store => |store| releaseStore(store, allocator),
            .deleted_index => |index| index.clear(allocator),
            // Old names stay allocated: a script wrapper may have read them.
            .generator, .created_store, .renamed_store, .created_index, .renamed_index, .version => {},
        };
        self.items.deinit(allocator);
        self.items = .empty;
    }

    pub fn rollback(self: *UndoLog, allocator: Allocator) void {
        while (self.items.pop()) |step| switch (step) {
            .added => |added| {
                if (added.store.find(added.key)) |position| {
                    removeEntries(added.store, added.key, allocator);
                    added.store.records.orderedRemove(position).free(allocator);
                }
                added.key.free(allocator);
            },
            .removed => |removed| {
                // Capacity was released by the removal being undone, so these
                // only fail if the process is out of memory.
                const position = removed.store.lowerBound(removed.record.key);
                removed.store.records.insert(allocator, position, removed.record) catch
                    removed.record.free(allocator);
                for (removed.entries) |item| {
                    const at = item.index.lowerBound(item.entry.key, item.entry.primary);
                    item.index.entries.insert(allocator, at, item.entry) catch item.entry.free(allocator);
                }
                allocator.free(removed.entries);
            },
            .generator => |previous| previous.store.generator = previous.value,
            .created_store => |store| {
                store.deleted = true;
                releaseStore(store, allocator);
            },
            .deleted_store => |store| store.deleted = false,
            .renamed_store => |renamed| renamed.store.name = renamed.old_name,
            .created_index => |index| {
                index.deleted = true;
                index.clear(allocator);
            },
            .deleted_index => |index| index.deleted = false,
            .renamed_index => |renamed| renamed.index.name = renamed.old_name,
            .version => |previous| previous.database.version = previous.value,
        };
        self.items.deinit(allocator);
        self.items = .empty;
    }
};

fn releaseStore(store: *ObjectStore, allocator: Allocator) void {
    for (store.records.items) |record| record.free(allocator);
    store.records.clearRetainingCapacity();
    for (store.indexes.items) |index| index.clear(allocator);
}

fn removeEntries(store: *ObjectStore, primary: Key, allocator: Allocator) void {
    for (store.indexes.items) |index| {
        var i: usize = 0;
        while (i < index.entries.items.len) {
            if (index.entries.items[i].primary.eql(primary)) {
                index.entries.orderedRemove(i).free(allocator);
            } else i += 1;
        }
    }
}

/// Remove the record at `position`, remembering it and its index entries.
pub fn removeAt(store: *ObjectStore, position: usize, undo: *UndoLog, allocator: Allocator) !void {
    const primary = store.records.items[position].key;

    var removed: std.ArrayList(Undo.RemovedEntry) = .empty;
    errdefer removed.deinit(allocator);
    var count: usize = 0;
    for (store.indexes.items) |index| {
        for (index.entries.items) |entry| {
            if (entry.primary.eql(primary)) count += 1;
        }
    }
    try removed.ensureTotalCapacityPrecise(allocator, count);
    try undo.items.ensureUnusedCapacity(allocator, 1);

    for (store.indexes.items) |index| {
        var i: usize = 0;
        while (i < index.entries.items.len) {
            if (index.entries.items[i].primary.eql(primary)) {
                removed.appendAssumeCapacity(.{ .index = index, .entry = index.entries.orderedRemove(i) });
            } else i += 1;
        }
    }
    const record = store.records.orderedRemove(position);
    undo.items.appendAssumeCapacity(.{ .removed = .{
        .store = store,
        .record = record,
        .entries = removed.toOwnedSliceAssert(),
    } });
}

/// Keys one record contributes to one index.
pub const IndexKeys = struct { index: *Index, keys: []const Key };

/// Insert or replace a record. `value` is copied.
pub fn put(
    store: *ObjectStore,
    key: Key,
    value: []const u8,
    index_keys: []const IndexKeys,
    overwrite: bool,
    undo: *UndoLog,
    allocator: Allocator,
) !void {
    const existing = store.find(key);
    if (existing != null and !overwrite) return error.ConstraintError;
    for (index_keys) |item| {
        if (!item.index.unique) continue;
        for (item.keys) |index_key| {
            if (item.index.conflicts(index_key, key)) return error.ConstraintError;
        }
    }
    if (existing) |position| try removeAt(store, position, undo, allocator);

    try undo.items.ensureUnusedCapacity(allocator, 1);
    try store.records.ensureUnusedCapacity(allocator, 1);
    const undo_key = try key.clone(allocator);
    errdefer undo_key.free(allocator);
    const record_key = try key.clone(allocator);
    errdefer record_key.free(allocator);
    const record_value = try allocator.dupe(u8, value);
    store.records.insertAssumeCapacity(store.lowerBound(key), .{ .key = record_key, .value = record_value });
    undo.items.appendAssumeCapacity(.{ .added = .{ .store = store, .key = undo_key } });

    for (index_keys) |item| {
        for (item.keys) |index_key| try item.index.insert(allocator, index_key, key);
    }
}

pub fn removeRange(store: *ObjectStore, range: Range, undo: *UndoLog, allocator: Allocator) !void {
    var i: usize = 0;
    while (i < store.records.items.len) {
        if (range.includes(store.records.items[i].key)) {
            try removeAt(store, i, undo, allocator);
        } else i += 1;
    }
}

pub const Database = struct {
    origin: *Origin,
    name: []const u8,
    version: u64 = 0,
    /// Deleted stores stay in the list, flagged.
    stores: std.ArrayList(*ObjectStore) = .empty,

    // Runtime state of the realms using this database. The pointed-to objects
    // belong to their realms and are removed when those are torn down.
    connections: std.ArrayList(*idb.IDBDatabase) = .empty,
    /// Unfinished transactions, in creation order.
    transactions: std.ArrayList(*idb.IDBTransaction) = .empty,
    /// Open and delete requests waiting for connections or an upgrade.
    waiting: std.ArrayList(*idb.IDBOpenDBRequest) = .empty,
    upgrading: ?*idb.IDBOpenDBRequest = null,

    pub fn store(self: *const Database, name: []const u8) ?*ObjectStore {
        for (self.stores.items) |candidate| {
            if (!candidate.deleted and std.mem.eql(u8, candidate.name, name)) return candidate;
        }
        return null;
    }

    pub fn createStore(self: *Database, name: []const u8, key_path: ?KeyPath, auto_increment: bool, undo: *UndoLog) !*ObjectStore {
        if (self.store(name) != null) return error.ConstraintError;
        const allocator = self.origin.allocator;
        try undo.items.ensureUnusedCapacity(allocator, 1);
        try self.stores.ensureUnusedCapacity(allocator, 1);
        const created = try allocator.create(ObjectStore);
        errdefer allocator.destroy(created);
        created.* = .{
            .name = try self.origin.intern(name),
            .key_path = if (key_path) |path| try path.clone(allocator) else null,
            .auto_increment = auto_increment,
        };
        self.stores.appendAssumeCapacity(created);
        undo.items.appendAssumeCapacity(.{ .created_store = created });
        return created;
    }

    pub fn createIndex(self: *Database, target: *ObjectStore, name: []const u8, key_path: KeyPath, unique: bool, multi_entry: bool, undo: *UndoLog) !*Index {
        if (target.index(name) != null) return error.ConstraintError;
        const allocator = self.origin.allocator;
        try undo.items.ensureUnusedCapacity(allocator, 1);
        try target.indexes.ensureUnusedCapacity(allocator, 1);
        const created = try allocator.create(Index);
        errdefer allocator.destroy(created);
        created.* = .{
            .name = try self.origin.intern(name),
            .key_path = try key_path.clone(allocator),
            .unique = unique,
            .multi_entry = multi_entry,
        };
        target.indexes.appendAssumeCapacity(created);
        undo.items.appendAssumeCapacity(.{ .created_index = created });
        return created;
    }

    /// Frees schema and records. Runtime lists must already be empty of live
    /// objects; only their backing memory is released.
    fn destroy(self: *Database) void {
        const allocator = self.origin.allocator;
        for (self.stores.items) |item| {
            releaseStore(item, allocator);
            for (item.indexes.items) |index| {
                index.entries.deinit(allocator);
                index.key_path.free(allocator);
                allocator.destroy(index);
            }
            item.indexes.deinit(allocator);
            item.records.deinit(allocator);
            if (item.key_path) |path| path.free(allocator);
            allocator.destroy(item);
        }
        self.stores.deinit(allocator);
        self.connections.deinit(allocator);
        self.transactions.deinit(allocator);
        self.waiting.deinit(allocator);
        allocator.destroy(self);
    }
};

pub const Origin = struct {
    allocator: Allocator,
    databases: std.ArrayList(*Database) = .empty,
    /// Deleted databases, kept for wrappers that still point at them.
    removed: std.ArrayList(*Database) = .empty,
    /// Names of databases, stores and indexes, stable for the Shed's lifetime.
    names: std.StringHashMapUnmanaged(void) = .empty,

    pub fn intern(self: *Origin, name: []const u8) ![]const u8 {
        if (self.names.getKey(name)) |existing| return existing;
        const copy = try self.allocator.dupe(u8, name);
        errdefer self.allocator.free(copy);
        try self.names.put(self.allocator, copy, {});
        return copy;
    }

    pub fn find(self: *const Origin, name: []const u8) ?*Database {
        for (self.databases.items) |database| {
            if (std.mem.eql(u8, database.name, name)) return database;
        }
        return null;
    }

    pub fn getOrCreate(self: *Origin, name: []const u8) !*Database {
        if (self.find(name)) |database| return database;
        try self.databases.ensureUnusedCapacity(self.allocator, 1);
        const database = try self.allocator.create(Database);
        errdefer self.allocator.destroy(database);
        database.* = .{ .origin = self, .name = try self.intern(name) };
        self.databases.appendAssumeCapacity(database);
        return database;
    }

    pub fn remove(self: *Origin, database: *Database) !void {
        const position = std.mem.indexOfScalar(*Database, self.databases.items, database) orelse return;
        try self.removed.append(self.allocator, database);
        _ = self.databases.orderedRemove(position);
        for (database.stores.items) |item| {
            item.deleted = true;
            releaseStore(item, self.allocator);
        }
    }

    fn destroy(self: *Origin) void {
        for (self.databases.items) |database| database.destroy();
        for (self.removed.items) |database| database.destroy();
        self.databases.deinit(self.allocator);
        self.removed.deinit(self.allocator);
        var it = self.names.keyIterator();
        while (it.next()) |name| self.allocator.free(name.*);
        self.names.deinit(self.allocator);
        self.allocator.destroy(self);
    }
};

/// All origins of one Session.
pub const Shed = struct {
    origins: std.StringHashMapUnmanaged(*Origin) = .empty,

    pub fn get(self: *const Shed, origin: []const u8) ?*Origin {
        return self.origins.get(origin);
    }

    pub fn getOrPut(self: *Shed, allocator: Allocator, origin: []const u8) !*Origin {
        if (self.origins.get(origin)) |existing| return existing;
        const key = try allocator.dupe(u8, origin);
        errdefer allocator.free(key);
        const created = try allocator.create(Origin);
        errdefer allocator.destroy(created);
        created.* = .{ .allocator = allocator };
        try self.origins.put(allocator, key, created);
        return created;
    }

    pub fn deinit(self: *Shed, allocator: Allocator) void {
        var it = self.origins.iterator();
        while (it.next()) |entry| {
            entry.value_ptr.*.destroy();
            allocator.free(entry.key_ptr.*);
        }
        self.origins.deinit(allocator);
        self.origins = .empty;
    }
};

const testing = std.testing;

test "idb.Store: rollback restores records, indexes and schema" {
    const allocator = testing.allocator;
    var shed: Shed = .{};
    defer shed.deinit(allocator);
    const origin = try shed.getOrPut(allocator, "https://example.test");
    const database = try origin.getOrCreate("db");

    var setup: UndoLog = .{};
    const store = try database.createStore("items", null, false, &setup);
    const index = try database.createIndex(store, "byTag", .{ .string = "tag" }, true, false, &setup);
    const tag: Key = .{ .string = "a" };
    try put(store, .{ .number = 1 }, "one", &.{.{ .index = index, .keys = &.{tag} }}, true, &setup, allocator);
    setup.commit(allocator);

    var undo: UndoLog = .{};
    try testing.expectError(error.ConstraintError, put(store, .{ .number = 2 }, "two", &.{.{ .index = index, .keys = &.{tag} }}, true, &undo, allocator));
    try testing.expectError(error.ConstraintError, put(store, .{ .number = 1 }, "again", &.{}, false, &undo, allocator));
    try put(store, .{ .number = 1 }, "changed", &.{.{ .index = index, .keys = &.{.{ .string = "b" }} }}, true, &undo, allocator);
    try removeRange(store, .{}, &undo, allocator);
    _ = try database.createStore("other", null, false, &undo);
    undo.rollback(allocator);

    try testing.expectEqual(1, store.records.items.len);
    try testing.expectEqualStrings("one", store.records.items[0].value);
    try testing.expectEqual(1, index.entries.items.len);
    try testing.expect(index.entries.items[0].key.eql(tag));
    try testing.expect(database.store("other") == null);
}
