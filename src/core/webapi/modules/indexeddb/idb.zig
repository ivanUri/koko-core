// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published by
// the Free Software Foundation, either version 3 or any later version.

// IndexedDB bindings for documents and workers.
// https://w3c.github.io/IndexedDB/
//
// Data lives in the Session's per-origin Store, so every realm of an origin sees
// the same databases. The objects here belong to the calling realm.
//
// Scheduling: a transaction starts once no older unfinished transaction with an
// overlapping scope could conflict with it. It then runs one request per task on
// its realm's scheduler and commits when the queue is empty. A realm that goes
// away (navigation, worker termination) aborts its transactions and closes its
// connections, so it never blocks the others.
//
// Approximations: storage is in memory for the life of the Session; a transaction
// stays usable until the task after its last request, so it is not reported
// inactive between tasks; a failed request's `error` is fired anew on the
// transaction rather than bubbled to it, and not on the connection.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");
const Event = @import("../event/Event.zig");
const IDBVersionChangeEvent = @import("../event/data/IDBVersionChangeEvent.zig");
const DOMException = @import("../dom/DOMException.zig");
const RealmLifecycleKernel = @import("../../../../runtime/RealmLifecycleKernel.zig");
const log = @import("../../../../support/log.zig");

const key_types = @import("Key.zig");
const storage = @import("Store.zig");
const serialization = @import("serialization.zig");

pub const Shed = storage.Shed;
const Key = key_types.Key;
const Range = key_types.Range;
const KeyPath = storage.KeyPath;
const Allocator = std.mem.Allocator;
const Execution = js.Execution;

/// Longer than zero so a microtask checkpoint runs between two request tasks:
/// promise wrappers issue their next request from a microtask.
const task_delay_ms = 1;
const max_generated_key: u64 = 1 << 53;
const max_key_depth = 32;

pub fn registerTypes() []const type {
    return &.{
        IDBFactory,
        IDBRequest,
        IDBOpenDBRequest,
        IDBDatabase,
        DOMStringList,
        IDBObjectStore,
        IDBIndex,
        IDBCursor,
        IDBKeyRange,
        IDBTransaction,
    };
}

// ---- realm helpers ---------------------------------------------------------

fn realmAlive(exec: *const Execution, owner: RealmLifecycleKernel.TaskOwner) bool {
    return !exec.isTaskOwnerStale(owner) and exec.canEnterJs(.allow_draining);
}

fn originOf(exec: *const Execution) !*storage.Origin {
    const origin: ?[]const u8 = switch (exec.context.global) {
        .frame => |frame| frame.origin,
        .worker => |wgs| wgs.origin,
    };
    const name = origin orelse blk: {
        if (std.mem.startsWith(u8, exec.url.*, "file:")) break :blk "file://";
        return error.SecurityError;
    };
    const session = exec.context.page.session;
    return session.idb.getOrPut(session.browser.app.allocator, name);
}

fn fire(
    exec: *const Execution,
    target: *EventTarget,
    event: *Event,
    handler: ?js.Function.Global,
    comptime context: []const u8,
) void {
    exec.dispatch(target, event, handler, .{ .context = context }) catch |err| {
        log.warn(.js, context, .{ .err = err });
    };
}

fn trustedEvent(exec: *const Execution, typ: []const u8, bubbles: bool, cancelable: bool) !*Event {
    return Event.initTrustedSlice(typ, .{ .bubbles = bubbles, .cancelable = cancelable }, exec.context.page);
}

fn versionEvent(exec: *const Execution, typ: []const u8, old_version: u64, new_version: ?u64) !*Event {
    const event = try IDBVersionChangeEvent.init(typ, .{
        .oldVersion = old_version,
        .newVersion = new_version,
    }, exec.context.page);
    Event.populatePrototypes(event, .{ .bubbles = false, .cancelable = false, .composed = false }, true);
    return event.asEvent();
}

fn jsUndefined(local: *const js.Local) !js.Value {
    return local.zigValueToJs(js.Undefined{}, .{});
}

fn property(value: js.Value, name: []const u8) ?js.Value {
    if (!value.isObject()) return null;
    return value.toObject().get(name) catch null;
}

// ---- keys ------------------------------------------------------------------

/// https://w3c.github.io/IndexedDB/#convert-value-to-key
/// The result is owned by `allocator`.
fn toKey(value: js.Value, allocator: Allocator, depth: u8) anyerror!Key {
    if (depth > max_key_depth) return error.DataError;
    if (value.isNumber()) {
        const number = try value.toF64();
        if (std.math.isNan(number)) return error.DataError;
        return .{ .number = number };
    }
    if (value.isString() != null) {
        return .{ .string = try value.toStringSliceWithAlloc(allocator) };
    }
    if (value.isArrayBuffer() or value.isArrayBufferView()) {
        return .{ .binary = try allocator.dupe(u8, try value.toStringSmart()) };
    }
    if (value.isArray()) {
        const array = value.toArray();
        const items = try allocator.alloc(Key, array.len());
        var done: usize = 0;
        errdefer {
            for (items[0..done]) |item| item.free(allocator);
            allocator.free(items);
        }
        while (done < items.len) : (done += 1) {
            items[done] = try toKey(try array.get(@intCast(done)), allocator, depth + 1);
        }
        return .{ .array = items };
    }
    if (value.isObject() and value.isInstanceOf("Date")) {
        const time = try value.toF64();
        if (std.math.isNan(time)) return error.DataError;
        return .{ .date = time };
    }
    return error.DataError;
}

fn keyToJs(local: *const js.Local, key: Key) anyerror!js.Value {
    return switch (key) {
        .number => |number| local.zigValueToJs(number, .{}),
        .date => |time| blk: {
            var buffer: [64]u8 = undefined;
            const source = try std.fmt.bufPrint(&buffer, "new Date({d})", .{time});
            break :blk local.exec(source, "idb-date-key");
        },
        .string => |string| local.zigValueToJs(string, .{}),
        .binary => |bytes| local.zigValueToJs(js.ArrayBuffer{ .values = bytes }, .{}),
        .array => |items| blk: {
            const array = local.newArray(@intCast(items.len));
            for (items, 0..) |item, i| {
                _ = try array.set(@intCast(i), try keyToJs(local, item), .{});
            }
            break :blk array.toValue();
        },
    };
}

fn pathValue(value: js.Value, path: []const u8) ?js.Value {
    if (path.len == 0) return value;
    var current = value;
    var parts = std.mem.splitScalar(u8, path, '.');
    while (parts.next()) |part| {
        if (current.isString()) |_| {
            if (!std.mem.eql(u8, part, "length")) return null;
            const text = current.toStringSlice() catch return null;
            const units = std.unicode.calcUtf16LeLen(text) catch return null;
            current = current.local.zigValueToJs(units, .{}) catch return null;
            continue;
        }
        current = property(current, part) orelse return null;
        if (current.isUndefined()) return null;
    }
    return current;
}

fn keyPathValue(value: js.Value, key_path: KeyPath) !?js.Value {
    return switch (key_path) {
        .string => |path| pathValue(value, path),
        .compound => |paths| blk: {
            const array = value.local.newArray(@intCast(paths.len));
            for (paths, 0..) |path, i| {
                const item = pathValue(value, path) orelse break :blk null;
                _ = try array.set(@intCast(i), item, .{});
            }
            break :blk array.toValue();
        },
    };
}

/// Store a generated key inside the value, creating the intermediate objects.
fn injectKey(value: js.Value, path: []const u8, key: js.Value) !void {
    var current = value;
    var parts = std.mem.splitScalar(u8, path, '.');
    while (parts.next()) |part| {
        if (!current.isObject()) return error.DataError;
        const object = current.toObject();
        if (parts.peek() == null) {
            _ = try object.set(part, key, .{});
            return;
        }
        var next = try object.get(part);
        if (next.isUndefined()) {
            next = value.local.newObject().toValue();
            _ = try object.set(part, next, .{});
        }
        current = next;
    }
}

fn parseKeyPath(value: js.Value, arena: Allocator) !?KeyPath {
    if (value.isNullOrUndefined()) return null;
    if (value.isString() != null) {
        return .{ .string = try value.toStringSliceWithAlloc(arena) };
    }
    if (!value.isArray()) return error.SyntaxError;
    const array = value.toArray();
    if (array.len() == 0) return error.SyntaxError;
    const paths = try arena.alloc([]const u8, array.len());
    for (paths, 0..) |*path, i| {
        const item = try array.get(@intCast(i));
        if (item.isString() == null) return error.SyntaxError;
        path.* = try item.toStringSliceWithAlloc(arena);
    }
    return .{ .compound = paths };
}

fn keyPathToJs(local: *const js.Local, key_path: ?KeyPath) !js.Value {
    const path = key_path orelse return .{ .local = local, .handle = local.isolate.initNull() };
    return switch (path) {
        .string => |string| local.zigValueToJs(string, .{}),
        .compound => |paths| blk: {
            const array = local.newArray(@intCast(paths.len));
            for (paths, 0..) |item, i| _ = try array.set(@intCast(i), item, .{});
            break :blk array.toValue();
        },
    };
}

/// A key or IDBKeyRange argument. Owned by `allocator`.
fn toRange(query: ?js.Value, allocator: Allocator) !Range {
    const value = query orelse return .{};
    if (value.isNullOrUndefined()) return .{};
    if (value.isBranded(IDBKeyRange)) {
        const range = try value.toZig(*IDBKeyRange);
        return range._range.clone(allocator);
    }
    const key = try toKey(value, allocator, 0);
    errdefer key.free(allocator);
    return .{ .lower = key, .upper = try key.clone(allocator) };
}

fn requiredRange(query: ?js.Value, allocator: Allocator) !Range {
    const value = query orelse return error.DataError;
    if (value.isNullOrUndefined()) return error.DataError;
    return toRange(value, allocator);
}

// ---- requests --------------------------------------------------------------

const Source = union(enum) {
    store: *IDBObjectStore,
    index: *IDBIndex,
    cursor: *IDBCursor,
};

const Kind = enum { value, key };

/// What a queued request does when its turn comes. Data is owned by the app
/// allocator and freed once the operation ran or was abandoned.
const Operation = union(enum) {
    none,
    get: struct { range: Range, kind: Kind },
    get_all: struct { range: Range, limit: u32, kind: Kind },
    count: Range,
    put: struct { key: ?Key, value: []u8, overwrite: bool },
    delete: Range,
    clear,
    cursor,

    fn free(self: *Operation, allocator: Allocator) void {
        switch (self.*) {
            .get => |op| op.range.free(allocator),
            .get_all => |op| op.range.free(allocator),
            .count, .delete => |range| range.free(allocator),
            .put => |op| {
                if (op.key) |key| key.free(allocator);
                allocator.free(op.value);
            },
            .none, .clear, .cursor => {},
        }
        self.* = .none;
    }
};

pub const IDBRequest = struct {
    pub const Type = union(enum) {
        generic,
        open: *IDBOpenDBRequest,
    };

    _proto: *EventTarget,
    _type: Type = .generic,
    _exec: *const Execution,
    _transaction: ?*IDBTransaction = null,
    _source: ?Source = null,
    _operation: Operation = .none,
    _result: ?js.Value.Global = null,
    _error: ?anyerror = null,
    _ready_state: enum { pending, done } = .pending,
    _on_success: ?js.Function.Global = null,
    _on_error: ?js.Function.Global = null,

    pub fn asEventTarget(self: *IDBRequest) *EventTarget {
        return self._proto;
    }

    pub fn getResult(self: *const IDBRequest, exec: *const Execution) !js.Value {
        if (self._ready_state == .pending) return error.InvalidStateError;
        const local = exec.context.local.?;
        return if (self._result) |*result| result.local(local) else try jsUndefined(local);
    }

    pub fn getError(self: *const IDBRequest) !?DOMException {
        if (self._ready_state == .pending) return error.InvalidStateError;
        return DOMException.fromError(self._error orelse return null);
    }

    pub fn getReadyState(self: *const IDBRequest) []const u8 {
        return @tagName(self._ready_state);
    }

    pub fn getTransaction(self: *const IDBRequest) ?*IDBTransaction {
        return self._transaction;
    }

    pub fn getSource(self: *const IDBRequest, exec: *const Execution) !js.Value {
        const local = exec.context.local.?;
        const source = self._source orelse return .{ .local = local, .handle = local.isolate.initNull() };
        return switch (source) {
            inline else => |target| local.zigValueToJs(target, .{}),
        };
    }

    pub fn getOnSuccess(self: *const IDBRequest) ?js.Function.Global {
        return self._on_success;
    }
    pub fn setOnSuccess(self: *IDBRequest, callback: ?js.Function.Global) void {
        self._on_success = callback;
    }
    pub fn getOnError(self: *const IDBRequest) ?js.Function.Global {
        return self._on_error;
    }
    pub fn setOnError(self: *IDBRequest, callback: ?js.Function.Global) void {
        self._on_error = callback;
    }

    fn succeed(self: *IDBRequest, value: js.Value) !void {
        self._result = try value.persist();
        self._error = null;
        self._ready_state = .done;
        const event = try trustedEvent(self._exec, "success", false, false);
        fire(self._exec, self._proto, event, self._on_success, "IDBRequest.success");
    }

    /// Returns true when a listener called preventDefault().
    fn fail(self: *IDBRequest, err: anyerror) !bool {
        self._result = null;
        self._error = err;
        self._ready_state = .done;
        const event = try trustedEvent(self._exec, "error", true, true);
        event.acquireRef();
        defer _ = event.releaseRef(self._exec.context.page);
        fire(self._exec, self._proto, event, self._on_error, "IDBRequest.error");
        return event.getDefaultPrevented();
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBRequest);
        pub const Meta = struct {
            pub const name = "IDBRequest";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const result = bridge.accessor(IDBRequest.getResult, null, .{ .dom_exception = true });
        pub const @"error" = bridge.accessor(IDBRequest.getError, null, .{ .dom_exception = true });
        pub const readyState = bridge.accessor(IDBRequest.getReadyState, null, .{});
        pub const transaction = bridge.accessor(IDBRequest.getTransaction, null, .{});
        pub const source = bridge.accessor(IDBRequest.getSource, null, .{});
        pub const onsuccess = bridge.accessor(IDBRequest.getOnSuccess, IDBRequest.setOnSuccess, .{});
        pub const onerror = bridge.accessor(IDBRequest.getOnError, IDBRequest.setOnError, .{});
    };
};

// ---- open and delete -------------------------------------------------------

/// A pending `versionchange` notification, owned by the notified realm. It is
/// detached from the request if the requesting realm goes away first.
const Notice = struct {
    request: ?*IDBOpenDBRequest,
    connection: *IDBDatabase,
    old_version: u64,
    new_version: ?u64,
    task_owner: RealmLifecycleKernel.TaskOwner,

    fn run(ptr: *anyopaque) anyerror!?u32 {
        const self: *Notice = @ptrCast(@alignCast(ptr));
        const connection = self.connection;
        if (!connection._closed and realmAlive(connection._exec, self.task_owner)) {
            var scope: js.Local.Scope = undefined;
            if (connection._exec.context.tryLocalScope(&scope)) {
                defer scope.deinit();
                const event = try versionEvent(connection._exec, "versionchange", self.old_version, self.new_version);
                fire(connection._exec, connection._proto, event, connection._on_version_change, "IDBDatabase.versionchange");
            }
        }
        self.done();
        return null;
    }

    fn cancelled(ptr: *anyopaque) void {
        const self: *Notice = @ptrCast(@alignCast(ptr));
        self.done();
    }

    fn done(self: *Notice) void {
        const request = self.request orelse return;
        self.request = null;
        request.noticeFinished(self);
    }
};

pub const IDBOpenDBRequest = struct {
    // IDBOpenDBRequest : IDBRequest : EventTarget. The parent carries only the
    // inheritance link; this interface shadows the request accessors.
    _proto: *IDBRequest,
    _exec: *const Execution,
    _task_owner: RealmLifecycleKernel.TaskOwner,
    _origin: *storage.Origin,
    _name: []const u8,
    _delete: bool,
    _requested_version: ?u64,
    _database: ?*storage.Database = null,
    _result: ?*IDBDatabase = null,
    _transaction: ?*IDBTransaction = null,
    _old_version: u64 = 0,
    _error: ?anyerror = null,
    _ready_state: enum { pending, done } = .pending,
    _phase: enum { opening, upgrading, upgraded, finished } = .opening,
    _queued: bool = false,
    _notified: bool = false,
    _blocked_fired: bool = false,
    _notices: std.ArrayList(*Notice) = .empty,
    _on_success: ?js.Function.Global = null,
    _on_error: ?js.Function.Global = null,
    _on_upgrade_needed: ?js.Function.Global = null,
    _on_blocked: ?js.Function.Global = null,

    pub fn getResult(self: *const IDBOpenDBRequest) !?*IDBDatabase {
        if (self._ready_state == .pending) return error.InvalidStateError;
        return self._result;
    }
    pub fn getTransaction(self: *const IDBOpenDBRequest) ?*IDBTransaction {
        return self._transaction;
    }
    pub fn getError(self: *const IDBOpenDBRequest) !?DOMException {
        if (self._ready_state == .pending) return error.InvalidStateError;
        return DOMException.fromError(self._error orelse return null);
    }
    pub fn getSource(_: *const IDBOpenDBRequest, exec: *const Execution) js.Value {
        const local = exec.context.local.?;
        return .{ .local = local, .handle = local.isolate.initNull() };
    }
    pub fn getReadyState(self: *const IDBOpenDBRequest) []const u8 {
        return @tagName(self._ready_state);
    }
    pub fn getOnSuccess(self: *const IDBOpenDBRequest) ?js.Function.Global {
        return self._on_success;
    }
    pub fn setOnSuccess(self: *IDBOpenDBRequest, callback: ?js.Function.Global) void {
        self._on_success = callback;
    }
    pub fn getOnError(self: *const IDBOpenDBRequest) ?js.Function.Global {
        return self._on_error;
    }
    pub fn setOnError(self: *IDBOpenDBRequest, callback: ?js.Function.Global) void {
        self._on_error = callback;
    }
    pub fn getOnUpgradeNeeded(self: *const IDBOpenDBRequest) ?js.Function.Global {
        return self._on_upgrade_needed;
    }
    pub fn setOnUpgradeNeeded(self: *IDBOpenDBRequest, callback: ?js.Function.Global) void {
        self._on_upgrade_needed = callback;
    }
    pub fn getOnBlocked(self: *const IDBOpenDBRequest) ?js.Function.Global {
        return self._on_blocked;
    }
    pub fn setOnBlocked(self: *IDBOpenDBRequest, callback: ?js.Function.Global) void {
        self._on_blocked = callback;
    }

    fn create(exec: *const Execution, name: []const u8, version: ?u64, delete: bool) !*IDBOpenDBRequest {
        const origin = try originOf(exec);
        const self = try exec._factory.idbOpenDBRequest(exec, IDBOpenDBRequest{
            ._proto = undefined,
            ._exec = exec,
            ._task_owner = exec.captureTaskOwner(),
            ._origin = origin,
            ._name = try origin.intern(name),
            ._delete = delete,
            ._requested_version = version,
        });
        try exec.context.trackTerminalResource(self, invalidate);
        try self.schedule();
        return self;
    }

    fn schedule(self: *IDBOpenDBRequest) !void {
        if (self._queued or self._phase == .finished) return;
        self._queued = true;
        errdefer self._queued = false;
        try self._exec.context.scheduler.add(self, run, task_delay_ms, .{
            .name = "IndexedDB.open",
            .low_priority = false,
            .finalizer = cancelled,
        });
    }

    fn cancelled(ptr: *anyopaque) void {
        const self: *IDBOpenDBRequest = @ptrCast(@alignCast(ptr));
        self._queued = false;
        self.abandon();
    }

    fn invalidate(ptr: *anyopaque) void {
        const self: *IDBOpenDBRequest = @ptrCast(@alignCast(ptr));
        self.abandon();
    }

    /// Give up without running script.
    fn abandon(self: *IDBOpenDBRequest) void {
        if (self._phase == .finished) return;
        self._phase = .finished;
        for (self._notices.items) |notice| notice.request = null;
        self._notices.clearRetainingCapacity();
        const database = self._database orelse return;
        removeFrom(*IDBOpenDBRequest, &database.waiting, self);
        if (database.upgrading == self) database.upgrading = null;
        wakeWaiting(database);
    }

    fn finish(self: *IDBOpenDBRequest) void {
        self._phase = .finished;
        self._ready_state = .done;
        self._exec.context.untrackTerminalResource(self);
    }

    fn run(ptr: *anyopaque) anyerror!?u32 {
        const self: *IDBOpenDBRequest = @ptrCast(@alignCast(ptr));
        self._queued = false;
        if (self._phase == .finished) return null;
        if (!realmAlive(self._exec, self._task_owner)) {
            self.abandon();
            return null;
        }
        var scope: js.Local.Scope = undefined;
        if (!self._exec.context.tryLocalScope(&scope)) {
            self.abandon();
            return null;
        }
        defer scope.deinit();

        switch (self._phase) {
            .opening => self.proceed() catch |err| try self.reportError(err),
            .upgraded => try self.succeed(),
            .upgrading, .finished => {},
        }
        return null;
    }

    fn proceed(self: *IDBOpenDBRequest) !void {
        if (self._delete and self._origin.find(self._name) == null) {
            return self.deleted(0);
        }
        const database = try self._origin.getOrCreate(self._name);
        self._database = database;
        if (database.upgrading) |other| {
            if (other != self) return self.wait(database);
        }

        if (self._delete) {
            if (database.connections.items.len > 0) return self.requestClose(database, null);
            const old_version = database.version;
            try self._origin.remove(database);
            wakeWaiting(database);
            return self.deleted(old_version);
        }

        const requested = self._requested_version orelse if (database.version == 0) 1 else database.version;
        if (requested < database.version) return error.VersionError;
        const upgrade = requested > database.version;
        if (upgrade and database.connections.items.len > 0) return self.requestClose(database, requested);

        const connection = try IDBDatabase.create(self._exec, database);
        self._result = connection;
        if (!upgrade) return self.succeed();

        errdefer connection.close();
        const transaction = try IDBTransaction.create(connection, .versionchange, &.{});
        transaction._open_request = self;
        const allocator = self._origin.allocator;
        try transaction._undo.items.append(allocator, .{ .version = .{ .database = database, .value = database.version } });
        self._old_version = database.version;
        database.version = requested;
        database.upgrading = self;
        connection._upgrade = transaction;
        self._transaction = transaction;
        self._phase = .upgrading;
        // The request is done while the upgrade runs: result and transaction
        // are readable from `upgradeneeded`.
        self._ready_state = .done;
        transaction.kick();
    }

    fn wait(self: *IDBOpenDBRequest, database: *storage.Database) !void {
        if (std.mem.indexOfScalar(*IDBOpenDBRequest, database.waiting.items, self) != null) return;
        try database.waiting.append(self._origin.allocator, self);
    }

    /// Ask the other connections to close; report `blocked` if they do not.
    fn requestClose(self: *IDBOpenDBRequest, database: *storage.Database, new_version: ?u64) !void {
        if (!self._notified) {
            self._notified = true;
            for (database.connections.items) |connection| {
                if (connection._closed) continue;
                const notice = try connection._exec.arena.create(Notice);
                notice.* = .{
                    .request = self,
                    .connection = connection,
                    .old_version = database.version,
                    .new_version = new_version,
                    .task_owner = connection._exec.captureTaskOwner(),
                };
                try self._notices.append(self._exec.arena, notice);
                try connection._exec.context.scheduler.add(notice, Notice.run, task_delay_ms, .{
                    .name = "IndexedDB.versionchange",
                    .low_priority = false,
                    .finalizer = Notice.cancelled,
                });
            }
        }
        if (self._notices.items.len > 0) return;

        try self.wait(database);
        if (self._blocked_fired) return;
        for (database.connections.items) |connection| {
            if (connection._closed) continue;
            self._blocked_fired = true;
            const event = try versionEvent(self._exec, "blocked", database.version, new_version);
            fire(self._exec, self._proto._proto, event, self._on_blocked, "IDBOpenDBRequest.blocked");
            return;
        }
    }

    fn noticeFinished(self: *IDBOpenDBRequest, notice: *Notice) void {
        removeFrom(*Notice, &self._notices, notice);
        if (self._notices.items.len > 0) return;
        self.schedule() catch |err| log.warn(.js, "IndexedDB.open", .{ .err = err });
    }

    fn upgradeNeeded(self: *IDBOpenDBRequest, new_version: u64) !void {
        const event = try versionEvent(self._exec, "upgradeneeded", self._old_version, new_version);
        fire(self._exec, self._proto._proto, event, self._on_upgrade_needed, "IDBOpenDBRequest.upgradeneeded");
    }

    fn upgradeCommitted(self: *IDBOpenDBRequest) void {
        self._transaction = null;
        self._phase = .upgraded;
        self._ready_state = .pending;
        if (self._result) |connection| connection._upgrade = null;
        if (self._database) |database| {
            database.upgrading = null;
            wakeWaiting(database);
        }
        self.schedule() catch |err| log.warn(.js, "IndexedDB.open", .{ .err = err });
    }

    /// The upgrade was rolled back. `notify` is false when the realm is gone.
    fn upgradeAborted(self: *IDBOpenDBRequest, notify: bool) void {
        const database = self._database orelse return;
        self._transaction = null;
        if (database.upgrading == self) database.upgrading = null;
        if (self._result) |connection| {
            connection._upgrade = null;
            connection.close();
        }
        self._result = null;
        if (database.version == 0 and database.connections.items.len == 0) {
            self._origin.remove(database) catch {};
        }
        wakeWaiting(database);
        if (!notify) return self.abandon();
        self.reportError(error.AbortError) catch |err| log.warn(.js, "IndexedDB.open", .{ .err = err });
    }

    fn succeed(self: *IDBOpenDBRequest) !void {
        const connection = self._result orelse return error.AbortError;
        if (connection._closed) {
            self._result = null;
            return self.reportError(error.AbortError);
        }
        self.finish();
        const event = try trustedEvent(self._exec, "success", false, false);
        fire(self._exec, self._proto._proto, event, self._on_success, "IDBOpenDBRequest.success");
    }

    fn deleted(self: *IDBOpenDBRequest, old_version: u64) !void {
        self.finish();
        const event = try versionEvent(self._exec, "success", old_version, null);
        fire(self._exec, self._proto._proto, event, self._on_success, "IDBOpenDBRequest.success");
    }

    fn reportError(self: *IDBOpenDBRequest, err: anyerror) !void {
        if (self._phase == .finished) return;
        self._error = err;
        self._result = null;
        self.finish();
        const event = try trustedEvent(self._exec, "error", true, true);
        fire(self._exec, self._proto._proto, event, self._on_error, "IDBOpenDBRequest.error");
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBOpenDBRequest);
        pub const Meta = struct {
            pub const name = "IDBOpenDBRequest";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const result = bridge.accessor(IDBOpenDBRequest.getResult, null, .{ .dom_exception = true });
        pub const @"error" = bridge.accessor(IDBOpenDBRequest.getError, null, .{ .dom_exception = true });
        pub const readyState = bridge.accessor(IDBOpenDBRequest.getReadyState, null, .{});
        pub const source = bridge.accessor(IDBOpenDBRequest.getSource, null, .{});
        pub const transaction = bridge.accessor(IDBOpenDBRequest.getTransaction, null, .{});
        pub const onsuccess = bridge.accessor(IDBOpenDBRequest.getOnSuccess, IDBOpenDBRequest.setOnSuccess, .{});
        pub const onerror = bridge.accessor(IDBOpenDBRequest.getOnError, IDBOpenDBRequest.setOnError, .{});
        pub const onupgradeneeded = bridge.accessor(IDBOpenDBRequest.getOnUpgradeNeeded, IDBOpenDBRequest.setOnUpgradeNeeded, .{});
        pub const onblocked = bridge.accessor(IDBOpenDBRequest.getOnBlocked, IDBOpenDBRequest.setOnBlocked, .{});
    };
};

fn removeFrom(comptime T: type, list: *std.ArrayList(T), item: T) void {
    if (std.mem.indexOfScalar(T, list.items, item)) |position| {
        _ = list.orderedRemove(position);
    }
}

fn wakeWaiting(database: *storage.Database) void {
    while (database.waiting.items.len > 0) {
        const request = database.waiting.orderedRemove(0);
        request.schedule() catch |err| log.warn(.js, "IndexedDB.open", .{ .err = err });
    }
}

// ---- connection ------------------------------------------------------------

pub const IDBDatabase = struct {
    _proto: *EventTarget,
    _exec: *const Execution,
    _data: *storage.Database,
    /// close() was called; the connection detaches once its transactions end.
    _closed: bool = false,
    _detached: bool = false,
    _upgrade: ?*IDBTransaction = null,
    _on_version_change: ?js.Function.Global = null,
    _on_close: ?js.Function.Global = null,
    _on_error: ?js.Function.Global = null,
    _on_abort: ?js.Function.Global = null,

    pub fn asEventTarget(self: *IDBDatabase) *EventTarget {
        return self._proto;
    }

    fn create(exec: *const Execution, data: *storage.Database) !*IDBDatabase {
        const self = try exec._factory.eventTarget(IDBDatabase{
            ._proto = undefined,
            ._exec = exec,
            ._data = data,
        });
        try data.connections.append(data.origin.allocator, self);
        errdefer removeFrom(*IDBDatabase, &data.connections, self);
        try exec.context.trackTerminalResource(self, invalidate);
        return self;
    }

    /// The realm is going away.
    fn invalidate(ptr: *anyopaque) void {
        const self: *IDBDatabase = @ptrCast(@alignCast(ptr));
        self._closed = true;
        const transactions = &self._data.transactions;
        var i: usize = 0;
        while (i < transactions.items.len) {
            const transaction = transactions.items[i];
            if (transaction._connection != self) {
                i += 1;
                continue;
            }
            transaction.abandon();
            i = 0;
        }
        self.maybeDetach();
    }

    fn maybeDetach(self: *IDBDatabase) void {
        if (!self._closed or self._detached) return;
        for (self._data.transactions.items) |transaction| {
            if (transaction._connection == self) return;
        }
        self._detached = true;
        removeFrom(*IDBDatabase, &self._data.connections, self);
        self._exec.context.untrackTerminalResource(self);
        wakeWaiting(self._data);
    }

    pub fn close(self: *IDBDatabase) void {
        self._closed = true;
        self.maybeDetach();
    }

    pub fn getName(self: *const IDBDatabase) []const u8 {
        return self._data.name;
    }

    pub fn getVersion(self: *const IDBDatabase) u64 {
        return self._data.version;
    }

    pub fn getObjectStoreNames(self: *const IDBDatabase, exec: *const Execution) !*DOMStringList {
        var names: std.ArrayList([]const u8) = .empty;
        for (self._data.stores.items) |store| {
            if (!store.deleted) try names.append(exec.arena, store.name);
        }
        return DOMStringList.create(exec, names.items);
    }

    fn upgradeTransaction(self: *const IDBDatabase) !*IDBTransaction {
        const transaction = self._upgrade orelse return error.InvalidStateError;
        try transaction.ensureActive();
        return transaction;
    }

    pub fn createObjectStore(self: *IDBDatabase, name: []const u8, options: ?js.Value, exec: *const Execution) !*IDBObjectStore {
        const transaction = try self.upgradeTransaction();
        var key_path: ?KeyPath = null;
        var auto_increment = false;
        if (options) |opts| {
            if (property(opts, "keyPath")) |value| key_path = try parseKeyPath(value, exec.call_arena);
            if (property(opts, "autoIncrement")) |value| {
                if (!value.isNullOrUndefined()) auto_increment = value.toBool();
            }
        }
        if (auto_increment) {
            if (key_path) |path| switch (path) {
                .string => |string| if (string.len == 0) return error.InvalidAccessError,
                .compound => return error.InvalidAccessError,
            };
        }
        const store = try self._data.createStore(name, key_path, auto_increment, &transaction._undo);
        return transaction.wrapStore(store);
    }

    pub fn deleteObjectStore(self: *IDBDatabase, name: []const u8) !void {
        const transaction = try self.upgradeTransaction();
        const store = self._data.store(name) orelse return error.NotFound;
        try transaction._undo.items.append(self._data.origin.allocator, .{ .deleted_store = store });
        store.deleted = true;
    }

    pub fn openTransaction(self: *IDBDatabase, names: js.Value, mode: ?[]const u8, exec: *const Execution) !*IDBTransaction {
        if (self._closed or self._upgrade != null) return error.InvalidStateError;

        const parsed: IDBTransaction.Mode = blk: {
            const value = mode orelse break :blk .readonly;
            if (std.mem.eql(u8, value, "readonly")) break :blk .readonly;
            if (std.mem.eql(u8, value, "readwrite")) break :blk .readwrite;
            return error.TypeError;
        };

        var scope: std.ArrayList(*storage.ObjectStore) = .empty;
        if (names.isBranded(DOMStringList)) {
            const list = try names.toZig(*DOMStringList);
            for (list._names) |name| try self.addToScope(&scope, name, exec.arena);
        } else if (names.isArray()) {
            const array = names.toArray();
            for (0..array.len()) |i| {
                const name = try (try array.get(@intCast(i))).toStringSlice();
                try self.addToScope(&scope, name, exec.arena);
            }
        } else {
            try self.addToScope(&scope, try names.toStringSlice(), exec.arena);
        }
        if (scope.items.len == 0) return error.InvalidAccessError;

        const created = try IDBTransaction.create(self, parsed, scope.items);
        created.kick();
        return created;
    }

    fn addToScope(self: *const IDBDatabase, scope: *std.ArrayList(*storage.ObjectStore), name: []const u8, arena: Allocator) !void {
        const store = self._data.store(name) orelse return error.NotFound;
        if (std.mem.indexOfScalar(*storage.ObjectStore, scope.items, store) == null) {
            try scope.append(arena, store);
        }
    }

    pub fn getOnVersionChange(self: *const IDBDatabase) ?js.Function.Global {
        return self._on_version_change;
    }
    pub fn setOnVersionChange(self: *IDBDatabase, callback: ?js.Function.Global) void {
        self._on_version_change = callback;
    }
    pub fn getOnClose(self: *const IDBDatabase) ?js.Function.Global {
        return self._on_close;
    }
    pub fn setOnClose(self: *IDBDatabase, callback: ?js.Function.Global) void {
        self._on_close = callback;
    }
    pub fn getOnError(self: *const IDBDatabase) ?js.Function.Global {
        return self._on_error;
    }
    pub fn setOnError(self: *IDBDatabase, callback: ?js.Function.Global) void {
        self._on_error = callback;
    }
    pub fn getOnAbort(self: *const IDBDatabase) ?js.Function.Global {
        return self._on_abort;
    }
    pub fn setOnAbort(self: *IDBDatabase, callback: ?js.Function.Global) void {
        self._on_abort = callback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBDatabase);
        pub const Meta = struct {
            pub const name = "IDBDatabase";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const name = bridge.accessor(IDBDatabase.getName, null, .{});
        pub const version = bridge.accessor(IDBDatabase.getVersion, null, .{});
        pub const objectStoreNames = bridge.accessor(IDBDatabase.getObjectStoreNames, null, .{});
        pub const createObjectStore = bridge.function(IDBDatabase.createObjectStore, .{ .dom_exception = true });
        pub const deleteObjectStore = bridge.function(IDBDatabase.deleteObjectStore, .{ .dom_exception = true });
        pub const transaction = bridge.function(IDBDatabase.openTransaction, .{ .dom_exception = true });
        pub const close = bridge.function(IDBDatabase.close, .{});
        pub const onversionchange = bridge.accessor(IDBDatabase.getOnVersionChange, IDBDatabase.setOnVersionChange, .{});
        pub const onclose = bridge.accessor(IDBDatabase.getOnClose, IDBDatabase.setOnClose, .{});
        pub const onerror = bridge.accessor(IDBDatabase.getOnError, IDBDatabase.setOnError, .{});
        pub const onabort = bridge.accessor(IDBDatabase.getOnAbort, IDBDatabase.setOnAbort, .{});
    };
};

pub const DOMStringList = struct {
    _names: []const []const u8 = &.{},

    /// Takes ownership of `names` (realm memory) and sorts them.
    fn create(exec: *const Execution, names: [][]const u8) !*DOMStringList {
        std.mem.sort([]const u8, names, {}, struct {
            fn lessThan(_: void, a: []const u8, b: []const u8) bool {
                return std.mem.lessThan(u8, a, b);
            }
        }.lessThan);
        return exec._factory.create(DOMStringList{ ._names = names });
    }

    pub fn getLength(self: *const DOMStringList) u32 {
        return @intCast(self._names.len);
    }

    pub fn contains(self: *const DOMStringList, name: []const u8) bool {
        for (self._names) |candidate| {
            if (std.mem.eql(u8, candidate, name)) return true;
        }
        return false;
    }

    pub fn item(self: *const DOMStringList, index: u32) ?[]const u8 {
        return if (index < self._names.len) self._names[index] else null;
    }

    pub fn indexedGet(self: *DOMStringList, index: usize) ![]const u8 {
        if (index >= self._names.len) return error.NotHandled;
        return self._names[index];
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(DOMStringList);
        pub const Meta = struct {
            pub const name = "DOMStringList";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const length = bridge.accessor(DOMStringList.getLength, null, .{});
        pub const @"[]" = bridge.indexed(DOMStringList.indexedGet, null, .{});
        pub const contains = bridge.function(DOMStringList.contains, .{});
        pub const item = bridge.function(DOMStringList.item, .{});
    };
};

// ---- transaction -----------------------------------------------------------

pub const IDBTransaction = struct {
    const Mode = enum { readonly, readwrite, versionchange };

    _proto: *EventTarget,
    _exec: *const Execution,
    _task_owner: RealmLifecycleKernel.TaskOwner,
    _connection: *IDBDatabase,
    _mode: Mode,
    /// Empty for versionchange, which covers the whole database.
    _scope: []const *storage.ObjectStore,
    _state: enum { pending, running, finished } = .pending,
    _aborted: bool = false,
    _queued: bool = false,
    _error: ?anyerror = null,
    _open_request: ?*IDBOpenDBRequest = null,
    /// Owned by the app allocator until the transaction finishes.
    _requests: std.ArrayList(*IDBRequest) = .empty,
    _next_request: usize = 0,
    _undo: storage.UndoLog = .{},
    _cursors: std.ArrayList(*IDBCursor) = .empty,
    _stores: std.ArrayList(*IDBObjectStore) = .empty,
    _on_complete: ?js.Function.Global = null,
    _on_error: ?js.Function.Global = null,
    _on_abort: ?js.Function.Global = null,

    pub fn asEventTarget(self: *IDBTransaction) *EventTarget {
        return self._proto;
    }

    fn create(connection: *IDBDatabase, mode: Mode, scope: []const *storage.ObjectStore) !*IDBTransaction {
        const exec = connection._exec;
        const self = try exec._factory.eventTarget(IDBTransaction{
            ._proto = undefined,
            ._exec = exec,
            ._task_owner = exec.captureTaskOwner(),
            ._connection = connection,
            ._mode = mode,
            ._scope = scope,
        });
        try connection._data.transactions.append(connection._data.origin.allocator, self);
        return self;
    }

    fn allocator(self: *const IDBTransaction) Allocator {
        return self._connection._data.origin.allocator;
    }

    fn overlaps(a: *const IDBTransaction, b: *const IDBTransaction) bool {
        if (a._mode == .versionchange or b._mode == .versionchange) return true;
        if (a._mode == .readonly and b._mode == .readonly) return false;
        for (a._scope) |store| {
            if (std.mem.indexOfScalar(*storage.ObjectStore, b._scope, store) != null) return true;
        }
        return false;
    }

    fn canStart(self: *const IDBTransaction) bool {
        for (self._connection._data.transactions.items) |older| {
            if (older == self) return true;
            if (self.overlaps(older)) return false;
        }
        return true;
    }

    /// Queue the next step, unless one is queued or an older transaction blocks.
    fn kick(self: *IDBTransaction) void {
        if (self._queued or self._state == .finished) return;
        if (!self._aborted and self._state == .pending and !self.canStart()) return;
        self._queued = true;
        self._exec.context.scheduler.add(self, pump, task_delay_ms, .{
            .name = "IndexedDB transaction",
            .low_priority = false,
            .finalizer = cancelled,
        }) catch |err| {
            self._queued = false;
            log.warn(.js, "IndexedDB transaction", .{ .err = err });
            self.abandon();
        };
    }

    fn cancelled(ptr: *anyopaque) void {
        const self: *IDBTransaction = @ptrCast(@alignCast(ptr));
        self._queued = false;
        self.abandon();
    }

    fn pump(ptr: *anyopaque) anyerror!?u32 {
        const self: *IDBTransaction = @ptrCast(@alignCast(ptr));
        self._queued = false;
        if (self._state == .finished) return null;
        var scope: js.Local.Scope = undefined;
        if (!realmAlive(self._exec, self._task_owner) or !self._exec.context.tryLocalScope(&scope)) {
            self.abandon();
            return null;
        }
        defer scope.deinit();

        if (self._aborted) {
            try self.finishAbort();
            return null;
        }
        if (self._state == .pending) {
            if (!self.canStart()) return null;
            self._state = .running;
            if (self._open_request) |request| {
                try request.upgradeNeeded(self._connection._data.version);
                self.kick();
                return null;
            }
        }
        if (self._next_request < self._requests.items.len) {
            const request = self._requests.items[self._next_request];
            self._next_request += 1;
            try self.execute(&scope.local, request);
            self.kick();
            return null;
        }
        try self.commitNow();
        return null;
    }

    fn execute(self: *IDBTransaction, local: *const js.Local, request: *IDBRequest) !void {
        const result = self.perform(local, request);
        request._operation.free(self.allocator());
        const value = result catch |err| {
            const prevented = try request.fail(err);
            if (prevented or self._aborted or self._state == .finished) return;
            self._error = err;
            const event = try trustedEvent(self._exec, "error", true, true);
            fire(self._exec, self._proto, event, self._on_error, "IDBTransaction.error");
            self.startAbort(err);
            return;
        };
        try request.succeed(value);
    }

    fn perform(self: *IDBTransaction, local: *const js.Local, request: *IDBRequest) !js.Value {
        const source = request._source.?;
        const store: *storage.ObjectStore = switch (source) {
            .store => |target| target._data,
            .index => |target| target._store._data,
            .cursor => |target| target.storeData(),
        };
        if (store.deleted) return error.InvalidStateError;
        const index: ?*storage.Index = switch (source) {
            .store => null,
            .index => |target| target._data,
            .cursor => |target| target.indexData(),
        };

        switch (request._operation) {
            .none => return jsUndefined(local),
            .get => |op| {
                if (index) |target| {
                    var view: View = .{ .store = store, .index = target };
                    const position = view.first(op.range) orelse return jsUndefined(local);
                    const primary = view.primaryAt(position);
                    return if (op.kind == .key) keyToJs(local, primary) else readValue(local, store, primary);
                }
                var view: View = .{ .store = store };
                const position = view.first(op.range) orelse return jsUndefined(local);
                const primary = view.primaryAt(position);
                return if (op.kind == .key) keyToJs(local, primary) else readValue(local, store, primary);
            },
            .get_all => |op| {
                var view: View = .{ .store = store, .index = index };
                const array = local.newArray(0);
                var position = view.start(op.range);
                var count: u32 = 0;
                while (position < view.len() and count < op.limit) : (position += 1) {
                    const key = view.keyAt(position);
                    if (op.range.aboveUpper(key)) break;
                    if (op.range.belowLower(key)) continue;
                    const primary = view.primaryAt(position);
                    const item = if (op.kind == .key) try keyToJs(local, primary) else try readValue(local, store, primary);
                    _ = try array.set(count, item, .{});
                    count += 1;
                }
                return array.toValue();
            },
            .count => |range| {
                var view: View = .{ .store = store, .index = index };
                var position = view.start(range);
                var total: u64 = 0;
                while (position < view.len()) : (position += 1) {
                    const key = view.keyAt(position);
                    if (range.aboveUpper(key)) break;
                    if (!range.belowLower(key)) total += 1;
                }
                return local.zigValueToJs(total, .{});
            },
            .put => return self.performPut(local, store, request),
            .delete => |range| {
                try storage.removeRange(store, range, &self._undo, self.allocator());
                return jsUndefined(local);
            },
            .clear => {
                try storage.removeRange(store, .{}, &self._undo, self.allocator());
                return jsUndefined(local);
            },
            .cursor => return source.cursor.step(local),
        }
    }

    fn performPut(self: *IDBTransaction, local: *const js.Local, store: *storage.ObjectStore, request: *IDBRequest) !js.Value {
        const op = request._operation.put;
        const arena = self._exec.call_arena;
        const value = try serialization.deserialize(local, op.value);
        var bytes: []const u8 = op.value;
        var injected: ?[]u8 = null;
        defer if (injected) |copy| self.allocator().free(copy);

        var key: ?Key = op.key;
        if (key == null) {
            if (store.key_path) |path| {
                if (try keyPathValue(value, path)) |found| key = try toKey(found, arena, 0);
            }
        }

        if (store.auto_increment) {
            const previous = store.generator;
            if (key) |explicit| {
                if (explicit == .number and explicit.number >= @as(f64, @floatFromInt(previous))) {
                    const capped = @min(explicit.number, @as(f64, @floatFromInt(max_generated_key)));
                    try self.setGenerator(store, @as(u64, @intFromFloat(@floor(capped))) + 1);
                }
            } else {
                if (previous > max_generated_key) return error.ConstraintError;
                try self.setGenerator(store, previous + 1);
                key = .{ .number = @floatFromInt(previous) };
                if (store.key_path) |path| {
                    // createObjectStore only allows a plain path with a generator.
                    try injectKey(value, path.string, try keyToJs(local, key.?));
                    injected = try serialization.serialize(value, self.allocator());
                    bytes = injected.?;
                }
            }
        }
        const primary = key orelse return error.DataError;

        var index_keys: std.ArrayList(storage.IndexKeys) = .empty;
        for (store.indexes.items) |index| {
            if (index.deleted) continue;
            const keys = try indexKeysOf(value, index, arena);
            if (keys.len > 0) try index_keys.append(arena, .{ .index = index, .keys = keys });
        }
        try storage.put(store, primary, bytes, index_keys.items, op.overwrite, &self._undo, self.allocator());
        return keyToJs(local, primary);
    }

    fn setGenerator(self: *IDBTransaction, store: *storage.ObjectStore, next: u64) !void {
        try self._undo.items.append(self.allocator(), .{ .generator = .{ .store = store, .value = store.generator } });
        store.generator = next;
    }

    /// Roll back at once; the events follow in a task.
    fn startAbort(self: *IDBTransaction, err: ?anyerror) void {
        if (self._aborted or self._state == .finished) return;
        self._aborted = true;
        self._error = err;
        self._undo.rollback(self.allocator());
        self.kick();
    }

    fn finishAbort(self: *IDBTransaction) !void {
        while (self._next_request < self._requests.items.len) {
            const request = self._requests.items[self._next_request];
            self._next_request += 1;
            request._operation.free(self.allocator());
            _ = try request.fail(error.AbortError);
        }
        const request = self._open_request;
        self.release();
        const event = try trustedEvent(self._exec, "abort", true, false);
        fire(self._exec, self._proto, event, self._on_abort, "IDBTransaction.abort");
        if (request) |open| open.upgradeAborted(true);
    }

    fn commitNow(self: *IDBTransaction) !void {
        const request = self._open_request;
        // The upgrade is over: `complete` listeners may open transactions.
        if (request != null) self._connection._upgrade = null;
        self._undo.commit(self.allocator());
        self.release();
        const event = try trustedEvent(self._exec, "complete", false, false);
        fire(self._exec, self._proto, event, self._on_complete, "IDBTransaction.complete");
        if (request) |open| open.upgradeCommitted();
    }

    /// End the transaction without running script.
    fn abandon(self: *IDBTransaction) void {
        if (self._state == .finished) return;
        if (!self._aborted) {
            self._aborted = true;
            self._undo.rollback(self.allocator());
        }
        const request = self._open_request;
        self.release();
        if (request) |open| open.upgradeAborted(false);
    }

    /// Free queued work and let blocked transactions and connections proceed.
    fn release(self: *IDBTransaction) void {
        const memory = self.allocator();
        self._state = .finished;
        for (self._requests.items) |request| request._operation.free(memory);
        self._requests.deinit(memory);
        self._requests = .empty;
        for (self._cursors.items) |cursor| cursor.release(memory);
        self._cursors.deinit(memory);
        self._cursors = .empty;

        const database = self._connection._data;
        removeFrom(*IDBTransaction, &database.transactions, self);
        for (database.transactions.items) |other| other.kick();
        self._connection.maybeDetach();
    }

    fn ensureActive(self: *const IDBTransaction) !void {
        if (self._state == .finished or self._aborted) return error.TransactionInactiveError;
    }

    fn enqueue(self: *IDBTransaction, request: *IDBRequest) !void {
        try self._requests.append(self.allocator(), request);
        // A running transaction is already queued or inside its own callback;
        // a new one was queued when it was created.
        self.kick();
    }

    /// Takes ownership of `operation`.
    fn newRequest(self: *IDBTransaction, source: Source, operation: Operation) !*IDBRequest {
        var owned = operation;
        errdefer owned.free(self.allocator());
        const created = try self._exec._factory.eventTarget(IDBRequest{
            ._proto = undefined,
            ._exec = self._exec,
            ._transaction = self,
            ._source = source,
        });
        try self.enqueue(created);
        created._operation = owned;
        return created;
    }

    fn wrapStore(self: *IDBTransaction, data: *storage.ObjectStore) !*IDBObjectStore {
        for (self._stores.items) |existing| {
            if (existing._data == data) return existing;
        }
        const created = try self._exec._factory.create(IDBObjectStore{ ._transaction = self, ._data = data });
        try self._stores.append(self._exec.arena, created);
        return created;
    }

    pub fn objectStore(self: *IDBTransaction, name: []const u8) !*IDBObjectStore {
        if (self._state == .finished) return error.InvalidStateError;
        const data = self._connection._data.store(name) orelse return error.NotFound;
        if (self._mode != .versionchange and std.mem.indexOfScalar(*storage.ObjectStore, self._scope, data) == null) {
            return error.NotFound;
        }
        return self.wrapStore(data);
    }

    pub fn abort(self: *IDBTransaction) !void {
        if (self._aborted or self._state == .finished) return error.InvalidStateError;
        self.startAbort(null);
    }

    /// Queued requests still run; the transaction commits after the last one.
    pub fn commit(self: *IDBTransaction) !void {
        if (self._aborted or self._state == .finished) return error.InvalidStateError;
        self.kick();
    }

    pub fn getMode(self: *const IDBTransaction) []const u8 {
        return @tagName(self._mode);
    }

    pub fn getDb(self: *const IDBTransaction) *IDBDatabase {
        return self._connection;
    }

    pub fn getDurability(_: *const IDBTransaction) []const u8 {
        return "default";
    }

    pub fn getError(self: *const IDBTransaction) ?DOMException {
        return DOMException.fromError(self._error orelse return null);
    }

    pub fn getObjectStoreNames(self: *const IDBTransaction, exec: *const Execution) !*DOMStringList {
        if (self._mode == .versionchange) return self._connection.getObjectStoreNames(exec);
        const names = try exec.arena.alloc([]const u8, self._scope.len);
        for (self._scope, names) |store, *name| name.* = store.name;
        return DOMStringList.create(exec, names);
    }

    pub fn getOnComplete(self: *const IDBTransaction) ?js.Function.Global {
        return self._on_complete;
    }
    pub fn setOnComplete(self: *IDBTransaction, callback: ?js.Function.Global) void {
        self._on_complete = callback;
    }
    pub fn getOnError(self: *const IDBTransaction) ?js.Function.Global {
        return self._on_error;
    }
    pub fn setOnError(self: *IDBTransaction, callback: ?js.Function.Global) void {
        self._on_error = callback;
    }
    pub fn getOnAbort(self: *const IDBTransaction) ?js.Function.Global {
        return self._on_abort;
    }
    pub fn setOnAbort(self: *IDBTransaction, callback: ?js.Function.Global) void {
        self._on_abort = callback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBTransaction);
        pub const Meta = struct {
            pub const name = "IDBTransaction";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const objectStore = bridge.function(IDBTransaction.objectStore, .{ .dom_exception = true });
        pub const objectStoreNames = bridge.accessor(IDBTransaction.getObjectStoreNames, null, .{});
        pub const mode = bridge.accessor(IDBTransaction.getMode, null, .{});
        pub const db = bridge.accessor(IDBTransaction.getDb, null, .{});
        pub const durability = bridge.accessor(IDBTransaction.getDurability, null, .{});
        pub const @"error" = bridge.accessor(IDBTransaction.getError, null, .{});
        pub const abort = bridge.function(IDBTransaction.abort, .{ .dom_exception = true });
        pub const commit = bridge.function(IDBTransaction.commit, .{ .dom_exception = true });
        pub const oncomplete = bridge.accessor(IDBTransaction.getOnComplete, IDBTransaction.setOnComplete, .{});
        pub const onerror = bridge.accessor(IDBTransaction.getOnError, IDBTransaction.setOnError, .{});
        pub const onabort = bridge.accessor(IDBTransaction.getOnAbort, IDBTransaction.setOnAbort, .{});
    };
};

fn readValue(local: *const js.Local, store: *const storage.ObjectStore, primary: Key) !js.Value {
    const position = store.find(primary) orelse return jsUndefined(local);
    return serialization.deserialize(local, store.records.items[position].value);
}

/// The keys a value contributes to an index. Invalid keys are left out.
fn indexKeysOf(value: js.Value, index: *const storage.Index, arena: Allocator) ![]const Key {
    const found = (try keyPathValue(value, index.key_path)) orelse return &.{};
    var keys: std.ArrayList(Key) = .empty;
    if (index.multi_entry and found.isArray()) {
        const array = found.toArray();
        for (0..array.len()) |i| {
            const key = toKey(try array.get(@intCast(i)), arena, 0) catch continue;
            try keys.append(arena, key);
        }
    } else {
        const key = toKey(found, arena, 0) catch return &.{};
        try keys.append(arena, key);
    }
    return keys.items;
}

/// A store or one of its indexes, seen as a sorted list of (key, primary key).
const View = struct {
    store: *const storage.ObjectStore,
    index: ?*const storage.Index = null,

    fn len(self: View) usize {
        return if (self.index) |index| index.entries.items.len else self.store.records.items.len;
    }

    fn keyAt(self: View, position: usize) Key {
        return if (self.index) |index| index.entries.items[position].key else self.store.records.items[position].key;
    }

    fn primaryAt(self: View, position: usize) Key {
        return if (self.index) |index| index.entries.items[position].primary else self.store.records.items[position].key;
    }

    fn lowerBound(self: View, key: Key, primary: ?Key) usize {
        return if (self.index) |index| index.lowerBound(key, primary) else self.store.lowerBound(key);
    }

    fn start(self: View, range: Range) usize {
        return if (range.lower) |lower| self.lowerBound(lower, null) else 0;
    }

    fn first(self: View, range: Range) ?usize {
        var position = self.start(range);
        while (position < self.len()) : (position += 1) {
            const key = self.keyAt(position);
            if (range.aboveUpper(key)) return null;
            if (!range.belowLower(key)) return position;
        }
        return null;
    }
};

// ---- object store ----------------------------------------------------------

pub const IDBObjectStore = struct {
    _transaction: *IDBTransaction,
    _data: *storage.ObjectStore,
    _indexes: std.ArrayList(*IDBIndex) = .empty,

    fn usable(self: *const IDBObjectStore) !*IDBTransaction {
        if (self._data.deleted) return error.InvalidStateError;
        try self._transaction.ensureActive();
        return self._transaction;
    }

    fn writable(self: *const IDBObjectStore) !*IDBTransaction {
        const transaction = try self.usable();
        if (transaction._mode == .readonly) return error.ReadOnlyError;
        return transaction;
    }

    fn upgrading(self: *const IDBObjectStore) !*IDBTransaction {
        if (self._data.deleted) return error.InvalidStateError;
        if (self._transaction._mode != .versionchange) return error.InvalidStateError;
        try self._transaction.ensureActive();
        return self._transaction;
    }

    fn write(self: *IDBObjectStore, value: js.Value, key_value: ?js.Value, overwrite: bool, source: Source) !*IDBRequest {
        const transaction = try self.writable();
        const store = self._data;
        const exec = transaction._exec;
        const memory = transaction.allocator();

        const explicit = if (key_value) |provided| !provided.isUndefined() else false;
        if (explicit and store.key_path != null) return error.DataError;
        if (!explicit and store.key_path == null and !store.auto_increment) return error.DataError;

        // newRequest owns the data once called, so these stop applying then.
        var owned_here = true;
        var key: ?Key = null;
        errdefer if (owned_here) {
            if (key) |owned| owned.free(memory);
        };
        if (explicit) key = try toKey(key_value.?, memory, 0);

        const bytes = try serialization.serialize(value, memory);
        errdefer if (owned_here) memory.free(bytes);

        // In-line keys are validated now, on the clone.
        if (store.key_path) |path| {
            const clone = try serialization.deserialize(value.local, bytes);
            if (try keyPathValue(clone, path)) |found| {
                _ = try toKey(found, exec.call_arena, 0);
            } else if (!store.auto_increment or !clone.isObject()) {
                return error.DataError;
            }
        }
        owned_here = false;
        return transaction.newRequest(source, .{ .put = .{ .key = key, .value = bytes, .overwrite = overwrite } });
    }

    pub fn put(self: *IDBObjectStore, value: js.Value, key: ?js.Value) !*IDBRequest {
        return self.write(value, key, true, .{ .store = self });
    }

    pub fn add(self: *IDBObjectStore, value: js.Value, key: ?js.Value) !*IDBRequest {
        return self.write(value, key, false, .{ .store = self });
    }

    pub fn get(self: *IDBObjectStore, query: js.Value) !*IDBRequest {
        const transaction = try self.usable();
        const range = try requiredRange(query, transaction.allocator());
        return transaction.newRequest(.{ .store = self }, .{ .get = .{ .range = range, .kind = .value } });
    }

    pub fn getKey(self: *IDBObjectStore, query: js.Value) !*IDBRequest {
        const transaction = try self.usable();
        const range = try requiredRange(query, transaction.allocator());
        return transaction.newRequest(.{ .store = self }, .{ .get = .{ .range = range, .kind = .key } });
    }

    pub fn getAll(self: *IDBObjectStore, query: ?js.Value, limit: ?u32) !*IDBRequest {
        return readAll(try self.usable(), .{ .store = self }, query, limit, .value);
    }

    pub fn getAllKeys(self: *IDBObjectStore, query: ?js.Value, limit: ?u32) !*IDBRequest {
        return readAll(try self.usable(), .{ .store = self }, query, limit, .key);
    }

    pub fn count(self: *IDBObjectStore, query: ?js.Value) !*IDBRequest {
        const transaction = try self.usable();
        const range = try toRange(query, transaction.allocator());
        return transaction.newRequest(.{ .store = self }, .{ .count = range });
    }

    pub fn delete(self: *IDBObjectStore, query: js.Value) !*IDBRequest {
        const transaction = try self.writable();
        const range = try requiredRange(query, transaction.allocator());
        return transaction.newRequest(.{ .store = self }, .{ .delete = range });
    }

    pub fn clear(self: *IDBObjectStore) !*IDBRequest {
        const transaction = try self.writable();
        return transaction.newRequest(.{ .store = self }, .clear);
    }

    pub fn openCursor(self: *IDBObjectStore, query: ?js.Value, direction: ?[]const u8) !*IDBRequest {
        return IDBCursor.open(try self.usable(), .{ .store = self }, query, direction, false);
    }

    pub fn openKeyCursor(self: *IDBObjectStore, query: ?js.Value, direction: ?[]const u8) !*IDBRequest {
        return IDBCursor.open(try self.usable(), .{ .store = self }, query, direction, true);
    }

    fn wrapIndex(self: *IDBObjectStore, data: *storage.Index) !*IDBIndex {
        for (self._indexes.items) |existing| {
            if (existing._data == data) return existing;
        }
        const exec = self._transaction._exec;
        const created = try exec._factory.create(IDBIndex{ ._store = self, ._data = data });
        try self._indexes.append(exec.arena, created);
        return created;
    }

    pub fn index(self: *IDBObjectStore, name: []const u8) !*IDBIndex {
        if (self._data.deleted or self._transaction._state == .finished) return error.InvalidStateError;
        const data = self._data.index(name) orelse return error.NotFound;
        return self.wrapIndex(data);
    }

    pub fn createIndex(self: *IDBObjectStore, name: []const u8, key_path: js.Value, options: ?js.Value, exec: *const Execution) !*IDBIndex {
        const transaction = try self.upgrading();
        const path = (try parseKeyPath(key_path, exec.call_arena)) orelse return error.SyntaxError;
        var unique = false;
        var multi_entry = false;
        if (options) |opts| {
            if (property(opts, "unique")) |value| unique = value.toBool();
            if (property(opts, "multiEntry")) |value| multi_entry = value.toBool();
        }
        if (multi_entry and path == .compound) return error.InvalidAccessError;

        const database = transaction._connection._data;
        const data = try database.createIndex(self._data, name, path, unique, multi_entry, &transaction._undo);
        errdefer data.deleted = true;
        // Requests already queued run later and maintain the index themselves.
        for (self._data.records.items) |record| {
            const value = try serialization.deserialize(key_path.local, record.value);
            for (try indexKeysOf(value, data, exec.call_arena)) |key| {
                if (unique and data.conflicts(key, record.key)) return error.ConstraintError;
                try data.insert(database.origin.allocator, key, record.key);
            }
        }
        return self.wrapIndex(data);
    }

    pub fn deleteIndex(self: *IDBObjectStore, name: []const u8) !void {
        const transaction = try self.upgrading();
        const data = self._data.index(name) orelse return error.NotFound;
        try transaction._undo.items.append(transaction.allocator(), .{ .deleted_index = data });
        data.deleted = true;
    }

    pub fn getName(self: *const IDBObjectStore) []const u8 {
        return self._data.name;
    }

    pub fn setName(self: *IDBObjectStore, name: []const u8) !void {
        const transaction = try self.upgrading();
        if (std.mem.eql(u8, name, self._data.name)) return;
        const database = transaction._connection._data;
        if (database.store(name) != null) return error.ConstraintError;
        const owned = try database.origin.intern(name);
        try transaction._undo.items.append(transaction.allocator(), .{ .renamed_store = .{ .store = self._data, .old_name = self._data.name } });
        self._data.name = owned;
    }

    pub fn getKeyPath(self: *const IDBObjectStore, exec: *const Execution) !js.Value {
        return keyPathToJs(exec.context.local.?, self._data.key_path);
    }

    pub fn getAutoIncrement(self: *const IDBObjectStore) bool {
        return self._data.auto_increment;
    }

    pub fn getTransaction(self: *const IDBObjectStore) *IDBTransaction {
        return self._transaction;
    }

    pub fn getIndexNames(self: *const IDBObjectStore, exec: *const Execution) !*DOMStringList {
        var names: std.ArrayList([]const u8) = .empty;
        for (self._data.indexes.items) |data| {
            if (!data.deleted) try names.append(exec.arena, data.name);
        }
        return DOMStringList.create(exec, names.items);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBObjectStore);
        pub const Meta = struct {
            pub const name = "IDBObjectStore";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const name = bridge.accessor(IDBObjectStore.getName, IDBObjectStore.setName, .{ .dom_exception = true });
        pub const keyPath = bridge.accessor(IDBObjectStore.getKeyPath, null, .{});
        pub const autoIncrement = bridge.accessor(IDBObjectStore.getAutoIncrement, null, .{});
        pub const transaction = bridge.accessor(IDBObjectStore.getTransaction, null, .{});
        pub const indexNames = bridge.accessor(IDBObjectStore.getIndexNames, null, .{});
        pub const put = bridge.function(IDBObjectStore.put, .{ .dom_exception = true });
        pub const add = bridge.function(IDBObjectStore.add, .{ .dom_exception = true });
        pub const get = bridge.function(IDBObjectStore.get, .{ .dom_exception = true });
        pub const getKey = bridge.function(IDBObjectStore.getKey, .{ .dom_exception = true });
        pub const getAll = bridge.function(IDBObjectStore.getAll, .{ .dom_exception = true });
        pub const getAllKeys = bridge.function(IDBObjectStore.getAllKeys, .{ .dom_exception = true });
        pub const count = bridge.function(IDBObjectStore.count, .{ .dom_exception = true });
        pub const delete = bridge.function(IDBObjectStore.delete, .{ .dom_exception = true });
        pub const clear = bridge.function(IDBObjectStore.clear, .{ .dom_exception = true });
        pub const openCursor = bridge.function(IDBObjectStore.openCursor, .{ .dom_exception = true });
        pub const openKeyCursor = bridge.function(IDBObjectStore.openKeyCursor, .{ .dom_exception = true });
        pub const index = bridge.function(IDBObjectStore.index, .{ .dom_exception = true });
        pub const createIndex = bridge.function(IDBObjectStore.createIndex, .{ .dom_exception = true });
        pub const deleteIndex = bridge.function(IDBObjectStore.deleteIndex, .{ .dom_exception = true });
    };
};

fn readAll(transaction: *IDBTransaction, source: Source, query: ?js.Value, limit: ?u32, kind: Kind) !*IDBRequest {
    const range = try toRange(query, transaction.allocator());
    // A count of 0 means no limit.
    const max = if (limit) |value| if (value == 0) std.math.maxInt(u32) else value else std.math.maxInt(u32);
    return transaction.newRequest(source, .{ .get_all = .{ .range = range, .limit = max, .kind = kind } });
}

// ---- index -----------------------------------------------------------------

pub const IDBIndex = struct {
    _store: *IDBObjectStore,
    _data: *storage.Index,

    fn usable(self: *const IDBIndex) !*IDBTransaction {
        if (self._data.deleted) return error.InvalidStateError;
        return self._store.usable();
    }

    pub fn get(self: *IDBIndex, query: js.Value) !*IDBRequest {
        const transaction = try self.usable();
        const range = try requiredRange(query, transaction.allocator());
        return transaction.newRequest(.{ .index = self }, .{ .get = .{ .range = range, .kind = .value } });
    }

    pub fn getKey(self: *IDBIndex, query: js.Value) !*IDBRequest {
        const transaction = try self.usable();
        const range = try requiredRange(query, transaction.allocator());
        return transaction.newRequest(.{ .index = self }, .{ .get = .{ .range = range, .kind = .key } });
    }

    pub fn getAll(self: *IDBIndex, query: ?js.Value, limit: ?u32) !*IDBRequest {
        return readAll(try self.usable(), .{ .index = self }, query, limit, .value);
    }

    pub fn getAllKeys(self: *IDBIndex, query: ?js.Value, limit: ?u32) !*IDBRequest {
        return readAll(try self.usable(), .{ .index = self }, query, limit, .key);
    }

    pub fn count(self: *IDBIndex, query: ?js.Value) !*IDBRequest {
        const transaction = try self.usable();
        const range = try toRange(query, transaction.allocator());
        return transaction.newRequest(.{ .index = self }, .{ .count = range });
    }

    pub fn openCursor(self: *IDBIndex, query: ?js.Value, direction: ?[]const u8) !*IDBRequest {
        return IDBCursor.open(try self.usable(), .{ .index = self }, query, direction, false);
    }

    pub fn openKeyCursor(self: *IDBIndex, query: ?js.Value, direction: ?[]const u8) !*IDBRequest {
        return IDBCursor.open(try self.usable(), .{ .index = self }, query, direction, true);
    }

    pub fn getName(self: *const IDBIndex) []const u8 {
        return self._data.name;
    }

    pub fn setName(self: *IDBIndex, name: []const u8) !void {
        if (self._data.deleted) return error.InvalidStateError;
        const transaction = try self._store.upgrading();
        if (std.mem.eql(u8, name, self._data.name)) return;
        if (self._store._data.index(name) != null) return error.ConstraintError;
        const owned = try transaction._connection._data.origin.intern(name);
        try transaction._undo.items.append(transaction.allocator(), .{ .renamed_index = .{ .index = self._data, .old_name = self._data.name } });
        self._data.name = owned;
    }

    pub fn getKeyPath(self: *const IDBIndex, exec: *const Execution) !js.Value {
        return keyPathToJs(exec.context.local.?, self._data.key_path);
    }

    pub fn getUnique(self: *const IDBIndex) bool {
        return self._data.unique;
    }

    pub fn getMultiEntry(self: *const IDBIndex) bool {
        return self._data.multi_entry;
    }

    pub fn getObjectStore(self: *const IDBIndex) *IDBObjectStore {
        return self._store;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBIndex);
        pub const Meta = struct {
            pub const name = "IDBIndex";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const name = bridge.accessor(IDBIndex.getName, IDBIndex.setName, .{ .dom_exception = true });
        pub const keyPath = bridge.accessor(IDBIndex.getKeyPath, null, .{});
        pub const unique = bridge.accessor(IDBIndex.getUnique, null, .{});
        pub const multiEntry = bridge.accessor(IDBIndex.getMultiEntry, null, .{});
        pub const objectStore = bridge.accessor(IDBIndex.getObjectStore, null, .{});
        pub const get = bridge.function(IDBIndex.get, .{ .dom_exception = true });
        pub const getKey = bridge.function(IDBIndex.getKey, .{ .dom_exception = true });
        pub const getAll = bridge.function(IDBIndex.getAll, .{ .dom_exception = true });
        pub const getAllKeys = bridge.function(IDBIndex.getAllKeys, .{ .dom_exception = true });
        pub const count = bridge.function(IDBIndex.count, .{ .dom_exception = true });
        pub const openCursor = bridge.function(IDBIndex.openCursor, .{ .dom_exception = true });
        pub const openKeyCursor = bridge.function(IDBIndex.openKeyCursor, .{ .dom_exception = true });
    };
};

// ---- cursor ----------------------------------------------------------------

pub const IDBCursor = struct {
    const Direction = enum { next, nextunique, prev, prevunique };

    const Pair = struct {
        key: Key,
        primary: Key,

        fn free(self: Pair, memory: Allocator) void {
            self.key.free(memory);
            self.primary.free(memory);
        }
    };

    const Move = union(enum) {
        advance: u32,
        /// continue(key) and continuePrimaryKey(key, primary).
        to: struct { key: Key, primary: ?Key },

        fn free(self: Move, memory: Allocator) void {
            switch (self) {
                .advance => {},
                .to => |target| {
                    target.key.free(memory);
                    if (target.primary) |primary| primary.free(memory);
                },
            }
        }
    };

    _request: *IDBRequest,
    _transaction: *IDBTransaction,
    _source: Source,
    _range: Range,
    _direction: Direction,
    _key_only: bool,
    _move: Move = .{ .advance = 1 },
    _position: ?Pair = null,
    /// Positioned on a record and no request in flight.
    _got_value: bool = false,
    _key: ?js.Value.Global = null,
    _primary_key: ?js.Value.Global = null,
    _value: ?js.Value.Global = null,

    fn open(transaction: *IDBTransaction, source: Source, query: ?js.Value, direction: ?[]const u8, key_only: bool) !*IDBRequest {
        const parsed: Direction = if (direction) |value|
            std.meta.stringToEnum(Direction, value) orelse return error.TypeError
        else
            .next;
        const memory = transaction.allocator();
        const self = try transaction._exec._factory.create(IDBCursor{
            ._request = undefined,
            ._transaction = transaction,
            ._source = source,
            ._range = .{},
            ._direction = parsed,
            ._key_only = key_only,
        });
        try transaction._cursors.append(memory, self);
        self._range = try toRange(query, memory);
        const request = try transaction.newRequest(.{ .cursor = self }, .cursor);
        self._request = request;
        return request;
    }

    fn release(self: *IDBCursor, memory: Allocator) void {
        self._range.free(memory);
        self._range = .{};
        self._move.free(memory);
        self._move = .{ .advance = 1 };
        if (self._position) |position| position.free(memory);
        self._position = null;
    }

    fn storeData(self: *const IDBCursor) *storage.ObjectStore {
        return switch (self._source) {
            .store => |target| target._data,
            .index => |target| target._store._data,
            .cursor => unreachable,
        };
    }

    fn indexData(self: *const IDBCursor) ?*storage.Index {
        return switch (self._source) {
            .store => null,
            .index => |target| target._data,
            .cursor => unreachable,
        };
    }

    fn reverse(self: *const IDBCursor) bool {
        return self._direction == .prev or self._direction == .prevunique;
    }

    /// The position following `after` in iteration order.
    fn following(self: *const IDBCursor, view: View, after: ?Pair) ?usize {
        const unique = self._direction == .nextunique or self._direction == .prevunique;
        if (!self.reverse()) {
            var position = if (after) |pair| view.lowerBound(pair.key, pair.primary) else view.start(self._range);
            while (position < view.len()) : (position += 1) {
                const key = view.keyAt(position);
                if (self._range.aboveUpper(key)) return null;
                if (self._range.belowLower(key)) continue;
                if (after) |pair| {
                    const by_key = key.order(pair.key);
                    if (unique and by_key != .gt) continue;
                    if (by_key == .lt) continue;
                    if (by_key == .eq and view.primaryAt(position).order(pair.primary) != .gt) continue;
                }
                return position;
            }
            return null;
        }

        var position = if (after) |pair| view.lowerBound(pair.key, if (unique) null else pair.primary) else view.len();
        while (position > 0) {
            position -= 1;
            const key = view.keyAt(position);
            if (self._range.belowLower(key)) return null;
            if (self._range.aboveUpper(key)) continue;
            // prevunique reports the lowest primary key of each index key.
            return if (self._direction == .prevunique) view.lowerBound(key, null) else position;
        }
        return null;
    }

    fn reached(self: *const IDBCursor, key: Key, primary: Key) bool {
        const target = switch (self._move) {
            .advance => return true,
            .to => |value| value,
        };
        var order = key.order(target.key);
        if (order == .eq) {
            if (target.primary) |value| order = primary.order(value);
        }
        return order == .eq or order == @as(std.math.Order, if (self.reverse()) .lt else .gt);
    }

    /// Run the queued movement and describe the new position.
    fn step(self: *IDBCursor, local: *const js.Local) !js.Value {
        const memory = self._transaction.allocator();
        const view: View = .{ .store = self.storeData(), .index = self.indexData() };

        var remaining: u32 = switch (self._move) {
            .advance => |count| count,
            .to => 1,
        };
        while (remaining > 0) {
            const position = self.following(view, self._position) orelse {
                if (self._position) |current| current.free(memory);
                self._position = null;
                self._key = null;
                self._primary_key = null;
                self._value = null;
                return .{ .local = local, .handle = local.isolate.initNull() };
            };
            const key = try view.keyAt(position).clone(memory);
            errdefer key.free(memory);
            const primary = try view.primaryAt(position).clone(memory);
            if (self._position) |current| current.free(memory);
            self._position = .{ .key = key, .primary = primary };
            if (self.reached(key, primary)) remaining -= 1;
        }

        const current = self._position.?;
        self._key = try (try keyToJs(local, current.key)).persist();
        self._primary_key = try (try keyToJs(local, current.primary)).persist();
        self._value = if (self._key_only) null else try (try readValue(local, self.storeData(), current.primary)).persist();
        self._got_value = true;
        return local.zigValueToJs(self, .{});
    }

    fn ready(self: *const IDBCursor) !void {
        try self._transaction.ensureActive();
        if (self.storeData().deleted) return error.InvalidStateError;
        if (!self._got_value) return error.InvalidStateError;
    }

    /// Re-queue the cursor's request. Takes ownership of `move`.
    fn advanceBy(self: *IDBCursor, move: Move) !void {
        const memory = self._transaction.allocator();
        self._move.free(memory);
        self._move = move;
        // On failure the caller still owns `move`.
        errdefer self._move = .{ .advance = 1 };
        self._got_value = false;
        self._request._ready_state = .pending;
        try self._transaction.enqueue(self._request);
        self._request._operation = .cursor;
    }

    pub fn @"continue"(self: *IDBCursor, key_value: ?js.Value) !void {
        try self.ready();
        const provided = key_value orelse return self.advanceBy(.{ .advance = 1 });
        if (provided.isUndefined()) return self.advanceBy(.{ .advance = 1 });
        const memory = self._transaction.allocator();
        const key = try toKey(provided, memory, 0);
        errdefer key.free(memory);
        const order = key.order(self._position.?.key);
        if (order != @as(std.math.Order, if (self.reverse()) .lt else .gt)) return error.DataError;
        return self.advanceBy(.{ .to = .{ .key = key, .primary = null } });
    }

    pub fn continuePrimaryKey(self: *IDBCursor, key_value: js.Value, primary_value: js.Value) !void {
        try self.ready();
        if (self.indexData() == null or self._direction == .nextunique or self._direction == .prevunique) {
            return error.InvalidAccessError;
        }
        const memory = self._transaction.allocator();
        const key = try toKey(key_value, memory, 0);
        errdefer key.free(memory);
        const primary = try toKey(primary_value, memory, 0);
        errdefer primary.free(memory);
        var order = key.order(self._position.?.key);
        if (order == .eq) order = primary.order(self._position.?.primary);
        if (order != @as(std.math.Order, if (self.reverse()) .lt else .gt)) return error.DataError;
        return self.advanceBy(.{ .to = .{ .key = key, .primary = primary } });
    }

    pub fn advance(self: *IDBCursor, count: u32) !void {
        if (count == 0) return error.TypeError;
        try self.ready();
        return self.advanceBy(.{ .advance = count });
    }

    fn objectStoreWrapper(self: *const IDBCursor) *IDBObjectStore {
        return switch (self._source) {
            .store => |target| target,
            .index => |target| target._store,
            .cursor => unreachable,
        };
    }

    pub fn update(self: *IDBCursor, value: js.Value) !*IDBRequest {
        try self.ready();
        if (self._key_only) return error.InvalidStateError;
        const target = self.objectStoreWrapper();
        const transaction = try target.writable();
        const memory = transaction.allocator();
        const primary = self._position.?.primary;

        var owned_here = true;
        const bytes = try serialization.serialize(value, memory);
        errdefer if (owned_here) memory.free(bytes);
        if (target._data.key_path) |path| {
            const clone = try serialization.deserialize(value.local, bytes);
            const found = (try keyPathValue(clone, path)) orelse return error.DataError;
            if (!(try toKey(found, transaction._exec.call_arena, 0)).eql(primary)) return error.DataError;
        }
        const key = try primary.clone(memory);
        owned_here = false;
        return transaction.newRequest(.{ .cursor = self }, .{ .put = .{ .key = key, .value = bytes, .overwrite = true } });
    }

    pub fn delete(self: *IDBCursor) !*IDBRequest {
        try self.ready();
        if (self._key_only) return error.InvalidStateError;
        const transaction = try self.objectStoreWrapper().writable();
        const memory = transaction.allocator();
        const key = try self._position.?.primary.clone(memory);
        const upper = key.clone(memory) catch |err| {
            key.free(memory);
            return err;
        };
        return transaction.newRequest(.{ .cursor = self }, .{ .delete = .{ .lower = key, .upper = upper } });
    }

    fn read(value: *const ?js.Value.Global, exec: *const Execution) !js.Value {
        const local = exec.context.local.?;
        return if (value.*) |*stored| stored.local(local) else jsUndefined(local);
    }

    pub fn getKey(self: *const IDBCursor, exec: *const Execution) !js.Value {
        return read(&self._key, exec);
    }

    pub fn getPrimaryKey(self: *const IDBCursor, exec: *const Execution) !js.Value {
        return read(&self._primary_key, exec);
    }

    pub fn getValue(self: *const IDBCursor, exec: *const Execution) !js.Value {
        return read(&self._value, exec);
    }

    pub fn getDirection(self: *const IDBCursor) []const u8 {
        return @tagName(self._direction);
    }

    pub fn getSource(self: *const IDBCursor, exec: *const Execution) !js.Value {
        const local = exec.context.local.?;
        return switch (self._source) {
            inline else => |target| local.zigValueToJs(target, .{}),
        };
    }

    pub fn getRequest(self: *const IDBCursor) *IDBRequest {
        return self._request;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBCursor);
        pub const Meta = struct {
            pub const name = "IDBCursor";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const key = bridge.accessor(IDBCursor.getKey, null, .{});
        pub const primaryKey = bridge.accessor(IDBCursor.getPrimaryKey, null, .{});
        pub const value = bridge.accessor(IDBCursor.getValue, null, .{});
        pub const direction = bridge.accessor(IDBCursor.getDirection, null, .{});
        pub const source = bridge.accessor(IDBCursor.getSource, null, .{});
        pub const request = bridge.accessor(IDBCursor.getRequest, null, .{});
        pub const @"continue" = bridge.function(IDBCursor.@"continue", .{ .dom_exception = true });
        pub const continuePrimaryKey = bridge.function(IDBCursor.continuePrimaryKey, .{ .dom_exception = true });
        pub const advance = bridge.function(IDBCursor.advance, .{ .dom_exception = true });
        pub const update = bridge.function(IDBCursor.update, .{ .dom_exception = true });
        pub const delete = bridge.function(IDBCursor.delete, .{ .dom_exception = true });
    };
};

// ---- key range -------------------------------------------------------------

pub const IDBKeyRange = struct {
    /// Keys live in realm memory.
    _range: Range,

    fn create(range: Range, exec: *const Execution) !*IDBKeyRange {
        return exec._factory.create(IDBKeyRange{ ._range = range });
    }

    pub fn only(value: js.Value, exec: *const Execution) !*IDBKeyRange {
        return create(Range.only(try toKey(value, exec.arena, 0)), exec);
    }

    pub fn lowerBound(value: js.Value, open: ?bool, exec: *const Execution) !*IDBKeyRange {
        return create(.{ .lower = try toKey(value, exec.arena, 0), .lower_open = open orelse false }, exec);
    }

    pub fn upperBound(value: js.Value, open: ?bool, exec: *const Execution) !*IDBKeyRange {
        return create(.{ .upper = try toKey(value, exec.arena, 0), .upper_open = open orelse false }, exec);
    }

    pub fn bound(lower_value: js.Value, upper_value: js.Value, lower_open: ?bool, upper_open: ?bool, exec: *const Execution) !*IDBKeyRange {
        const lower = try toKey(lower_value, exec.arena, 0);
        const upper = try toKey(upper_value, exec.arena, 0);
        const order = lower.order(upper);
        const open_lower = lower_open orelse false;
        const open_upper = upper_open orelse false;
        if (order == .gt or (order == .eq and (open_lower or open_upper))) return error.DataError;
        return create(.{ .lower = lower, .upper = upper, .lower_open = open_lower, .upper_open = open_upper }, exec);
    }

    pub fn includes(self: *const IDBKeyRange, value: js.Value, exec: *const Execution) !bool {
        return self._range.includes(try toKey(value, exec.call_arena, 0));
    }

    pub fn getLower(self: *const IDBKeyRange, exec: *const Execution) !js.Value {
        const local = exec.context.local.?;
        return if (self._range.lower) |key| keyToJs(local, key) else jsUndefined(local);
    }

    pub fn getUpper(self: *const IDBKeyRange, exec: *const Execution) !js.Value {
        const local = exec.context.local.?;
        return if (self._range.upper) |key| keyToJs(local, key) else jsUndefined(local);
    }

    pub fn getLowerOpen(self: *const IDBKeyRange) bool {
        return self._range.lower_open or self._range.lower == null;
    }

    pub fn getUpperOpen(self: *const IDBKeyRange) bool {
        return self._range.upper_open or self._range.upper == null;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBKeyRange);
        pub const Meta = struct {
            pub const name = "IDBKeyRange";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const lower = bridge.accessor(IDBKeyRange.getLower, null, .{});
        pub const upper = bridge.accessor(IDBKeyRange.getUpper, null, .{});
        pub const lowerOpen = bridge.accessor(IDBKeyRange.getLowerOpen, null, .{});
        pub const upperOpen = bridge.accessor(IDBKeyRange.getUpperOpen, null, .{});
        pub const includes = bridge.function(IDBKeyRange.includes, .{ .dom_exception = true });
        pub const only = bridge.function(IDBKeyRange.only, .{ .static = true, .dom_exception = true });
        pub const lowerBound = bridge.function(IDBKeyRange.lowerBound, .{ .static = true, .dom_exception = true });
        pub const upperBound = bridge.function(IDBKeyRange.upperBound, .{ .static = true, .dom_exception = true });
        pub const bound = bridge.function(IDBKeyRange.bound, .{ .static = true, .dom_exception = true });
    };
};

// ---- factory ---------------------------------------------------------------

pub const IDBFactory = struct {
    _pad: bool = false,

    pub const Snapshot = struct {
        name: []const u8,
        version: u64,
        object_store_count: usize,
        record_count: usize,
    };

    /// Returns metadata only. Record values deliberately stay in the browser
    /// runtime and are never copied to durable observability logs.
    pub fn appendSnapshot(origin: *const storage.Origin, entries: *std.ArrayList(Snapshot), allocator: Allocator) !void {
        for (origin.databases.items) |database| {
            var store_count: usize = 0;
            var record_count: usize = 0;
            for (database.stores.items) |store| {
                if (store.deleted) continue;
                store_count += 1;
                record_count += store.records.items.len;
            }
            try entries.append(allocator, .{
                .name = database.name,
                .version = database.version,
                .object_store_count = store_count,
                .record_count = record_count,
            });
        }
    }

    pub fn open(_: *const IDBFactory, name: []const u8, version: ?js.Value, exec: *const Execution) !*IDBOpenDBRequest {
        var requested: ?u64 = null;
        if (version) |value| {
            if (!value.isUndefined()) {
                const number = @trunc(try value.toF64());
                if (!(number >= 1 and number <= @as(f64, @floatFromInt(max_generated_key)))) return error.TypeError;
                requested = @intFromFloat(number);
            }
        }
        return IDBOpenDBRequest.create(exec, name, requested, false);
    }

    pub fn deleteDatabase(_: *const IDBFactory, name: []const u8, exec: *const Execution) !*IDBOpenDBRequest {
        return IDBOpenDBRequest.create(exec, name, null, true);
    }

    pub fn databases(_: *const IDBFactory, exec: *const Execution) !js.Promise {
        const local = exec.context.local.?;
        const origin = try originOf(exec);
        const array = local.newArray(0);
        var count: u32 = 0;
        for (origin.databases.items) |database| {
            // Version 0 is a database whose first upgrade has not happened.
            if (database.version == 0) continue;
            const entry = local.newObject();
            _ = try entry.set("name", database.name, .{});
            _ = try entry.set("version", database.version, .{});
            _ = try array.set(count, entry, .{});
            count += 1;
        }
        return local.resolvePromise(array);
    }

    pub fn cmp(_: *const IDBFactory, first: js.Value, second: js.Value, exec: *const Execution) !i32 {
        const a = try toKey(first, exec.call_arena, 0);
        const b = try toKey(second, exec.call_arena, 0);
        return switch (a.order(b)) {
            .lt => -1,
            .eq => 0,
            .gt => 1,
        };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(IDBFactory);
        pub const Meta = struct {
            pub const name = "IDBFactory";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const open = bridge.function(IDBFactory.open, .{ .dom_exception = true });
        pub const deleteDatabase = bridge.function(IDBFactory.deleteDatabase, .{ .dom_exception = true });
        pub const databases = bridge.function(IDBFactory.databases, .{ .dom_exception = true });
        pub const cmp = bridge.function(IDBFactory.cmp, .{ .dom_exception = true });
    };
};

test "WebApi: IndexedDB" {
    const testing = @import("../../../../testing/testing.zig");
    try testing.htmlRunner("indexeddb.html", .{});
    try testing.htmlRunner("indexeddb_worker.html", .{});
}

test {
    _ = key_types;
    _ = storage;
}
