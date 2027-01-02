// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

//! The Cache API, kept in memory per origin for the life of the Session.
//!
//! Each stored entry owns one arena, released when the entry is replaced or
//! deleted. A `Cache` handle whose cache was deleted sees it empty.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const URL = @import("../../../browser/URL.zig");
const Request = @import("../net/Request.zig");
const Response = @import("../net/Response.zig");
const Headers = @import("../net/Headers.zig");
const Fetch = @import("../net/Fetch.zig");
const Allocator = std.mem.Allocator;

/// Bytes of bodies, URLs and headers one Session may keep.
const max_bytes = 256 * 1024 * 1024;

const Pair = struct { name: []const u8, value: []const u8 };

const Record = struct {
    url: []const u8,
    method: []const u8,
    request_headers: []const Pair,
    status: u16,
    status_text: []const u8,
    response_url: []const u8,
    type: Response.Type,
    redirected: bool,
    headers: []const Pair,
    body: []const u8,

    fn size(self: *const Record) usize {
        var total = self.url.len + self.response_url.len + self.body.len;
        for (self.headers) |pair| total += pair.name.len + pair.value.len;
        for (self.request_headers) |pair| total += pair.name.len + pair.value.len;
        return total;
    }

    fn dupe(self: Record, arena: Allocator) !Record {
        var copy = self;
        copy.url = try arena.dupe(u8, self.url);
        copy.method = try arena.dupe(u8, self.method);
        copy.request_headers = try dupePairs(arena, self.request_headers);
        copy.status_text = try arena.dupe(u8, self.status_text);
        copy.response_url = try arena.dupe(u8, self.response_url);
        copy.headers = try dupePairs(arena, self.headers);
        copy.body = try arena.dupe(u8, self.body);
        return copy;
    }
};

fn dupePairs(arena: Allocator, pairs: []const Pair) ![]const Pair {
    const copy = try arena.alloc(Pair, pairs.len);
    for (pairs, copy) |pair, *out| {
        out.* = .{ .name = try arena.dupe(u8, pair.name), .value = try arena.dupe(u8, pair.value) };
    }
    return copy;
}

const Entry = struct {
    arena: std.heap.ArenaAllocator,
    record: Record,
};

const CacheData = struct {
    origin: []const u8,
    name: []const u8,
    entries: std.ArrayList(*Entry) = .empty,
    deleted: bool = false,
};

/// Every cache of every origin. Owned by the Session.
pub const Store = struct {
    arena: ?std.heap.ArenaAllocator = null,
    /// In creation order, which `keys()` and `match()` follow.
    caches: std.ArrayList(*CacheData) = .empty,
    bytes: usize = 0,

    pub fn deinit(self: *Store, allocator: Allocator) void {
        for (self.caches.items) |data| {
            self.clear(allocator, data);
            data.entries.deinit(allocator);
        }
        self.caches.deinit(allocator);
        if (self.arena) |*arena| arena.deinit();
        self.* = .{};
    }

    fn find(self: *Store, origin: []const u8, name: []const u8) ?*CacheData {
        for (self.caches.items) |data| {
            if (!data.deleted and std.mem.eql(u8, data.origin, origin) and std.mem.eql(u8, data.name, name)) return data;
        }
        return null;
    }

    fn open(self: *Store, allocator: Allocator, origin: []const u8, name: []const u8) !*CacheData {
        if (self.find(origin, name)) |data| return data;
        if (self.arena == null) self.arena = .init(allocator);
        const arena = self.arena.?.allocator();
        const data = try arena.create(CacheData);
        data.* = .{ .origin = try arena.dupe(u8, origin), .name = try arena.dupe(u8, name) };
        try self.caches.append(allocator, data);
        return data;
    }

    fn remove(self: *Store, allocator: Allocator, data: *CacheData, index: usize) void {
        const entry = data.entries.orderedRemove(index);
        self.bytes -= entry.record.size();
        entry.arena.deinit();
        allocator.destroy(entry);
    }

    fn clear(self: *Store, allocator: Allocator, data: *CacheData) void {
        while (data.entries.items.len > 0) self.remove(allocator, data, data.entries.items.len - 1);
    }

    /// Replaces the entries the new record's request matches.
    fn put(self: *Store, allocator: Allocator, data: *CacheData, record: Record) !void {
        if (self.bytes + record.size() > max_bytes) return error.QuotaExceeded;
        const entry = try allocator.create(Entry);
        errdefer allocator.destroy(entry);
        entry.arena = .init(allocator);
        errdefer entry.arena.deinit();
        entry.record = try record.dupe(entry.arena.allocator());
        try data.entries.ensureUnusedCapacity(allocator, 1);

        const query = Query{ .url = record.url, .method = record.method, .headers = record.request_headers };
        var i = data.entries.items.len;
        while (i > 0) {
            i -= 1;
            if (query.matches(&data.entries.items[i].record, .{})) self.remove(allocator, data, i);
        }
        data.entries.appendAssumeCapacity(entry);
        self.bytes += record.size();
    }
};

pub const QueryOptions = struct {
    ignoreSearch: bool = false,
    ignoreMethod: bool = false,
    ignoreVary: bool = false,
    cacheName: ?[]const u8 = null,
};

const Query = struct {
    url: []const u8,
    method: []const u8,
    headers: []const Pair,

    fn from(input: Request.Input, exec: *const Execution) !Query {
        switch (input) {
            .url => |url| {
                const resolved = try URL.resolve(exec.call_arena, exec.base(), url, .{ .always_dupe = true, .encoding = exec.charset.* });
                return .{ .url = withoutFragment(resolved), .method = "GET", .headers = &.{} };
            },
            .request => |request| return .{
                .url = withoutFragment(request._url),
                .method = request._method,
                .headers = try pairsOf(request._headers, exec.call_arena),
            },
        }
    }

    fn matches(self: Query, record: *const Record, options: QueryOptions) bool {
        if (!options.ignoreMethod and !std.mem.eql(u8, self.method, "GET")) return false;
        const wanted = if (options.ignoreSearch) withoutSearch(self.url) else self.url;
        const stored = if (options.ignoreSearch) withoutSearch(record.url) else record.url;
        if (!std.mem.eql(u8, wanted, stored)) return false;
        if (options.ignoreVary) return true;
        for (record.headers) |header| {
            if (!std.ascii.eqlIgnoreCase(header.name, "vary")) continue;
            var names = std.mem.splitScalar(u8, header.value, ',');
            while (names.next()) |raw| {
                const name = std.mem.trim(u8, raw, " \t");
                if (name.len == 0) continue;
                const mine = headerValue(self.headers, name);
                const theirs = headerValue(record.request_headers, name);
                if ((mine == null) != (theirs == null)) return false;
                if (mine != null and !std.mem.eql(u8, mine.?, theirs.?)) return false;
            }
        }
        return true;
    }
};

fn headerValue(pairs: []const Pair, name: []const u8) ?[]const u8 {
    for (pairs) |pair| {
        if (std.ascii.eqlIgnoreCase(pair.name, name)) return pair.value;
    }
    return null;
}

fn withoutFragment(url: []const u8) []const u8 {
    return url[0 .. std.mem.indexOfScalar(u8, url, '#') orelse url.len];
}

fn withoutSearch(url: []const u8) []const u8 {
    return url[0 .. std.mem.indexOfScalar(u8, url, '?') orelse url.len];
}

fn pairsOf(headers_: ?*Headers, arena: Allocator) ![]const Pair {
    const headers = headers_ orelse return &.{};
    const entries = headers._list._entries.items;
    const pairs = try arena.alloc(Pair, entries.len);
    for (entries, pairs) |*entry, *pair| {
        pair.* = .{ .name = entry.name.str(), .value = entry.value.str() };
    }
    return pairs;
}

/// A new Response over a stored record; the caller's realm owns it.
fn toResponse(record: *const Record, exec: *const Execution) !*Response {
    const response = try Response.init(null, .{ .status = record.status }, exec);
    errdefer response.deinit(exec.context.page);
    const arena = response._arena;
    response._status_text = try arena.dupe(u8, record.status_text);
    response._url = try arena.dupeSentinel(u8, record.response_url, 0);
    response._type = record.type;
    response._is_redirected = record.redirected;
    if (record.body.len > 0) response._body = .{ .bytes = try arena.dupe(u8, record.body) };
    for (record.headers) |pair| {
        try response._headers._list.append(exec.arena, pair.name, pair.value);
    }
    response._headers._immutable = record.type != .default;
    return response;
}

fn toRequest(record: *const Record, exec: *const Execution) !*Request {
    const url = try exec.call_arena.dupeSentinel(u8, record.url, 0);
    const request = try Request.init(.{ .url = url }, null, exec);
    request._method = try exec.arena.dupe(u8, record.method);
    if (record.request_headers.len > 0) {
        const headers = try Headers.init(null, exec);
        for (record.request_headers) |pair| try headers._list.append(exec.arena, pair.name, pair.value);
        request._headers = headers;
    }
    return request;
}

/// The caller's origin; opaque origins have no storage.
fn originOf(exec: *const Execution) ?[]const u8 {
    return switch (exec.context.global) {
        .frame => |frame| frame.origin,
        .worker => |worker| worker.origin,
    };
}

fn storeOf(exec: *const Execution) *Store {
    return &exec.context.page.session.cache_storage;
}

fn allocatorOf(exec: *const Execution) Allocator {
    return exec.context.page.session.browser.app.allocator;
}

/// `put`, `add` and `addAll`: every response body is read first, then all the
/// entries are written together, so a failure writes nothing.
const Job = struct {
    exec: *const Execution,
    data: *CacheData,
    resolver: js.PromiseResolver.Global,
    items: []Item,
    pending: usize,
    failed: bool = false,

    const Item = struct {
        job: *Job,
        record: Record,
    };

    /// State lives in the realm's arena: a realm torn down mid-read drops it.
    fn create(data: *CacheData, count: usize, resolver: js.PromiseResolver, exec: *const Execution) !*Job {
        const job = try exec.arena.create(Job);
        job.* = .{
            .exec = exec,
            .data = data,
            .resolver = try resolver.persist(),
            .items = try exec.arena.alloc(Item, count),
            .pending = count,
        };
        for (job.items) |*item| item.job = job;
        return job;
    }

    /// Takes the request half of the entry, or throws as `put` must.
    fn setRequest(item: *Item, query: Query) !void {
        if (!std.mem.eql(u8, query.method, "GET")) return error.TypeError;
        if (!std.mem.startsWith(u8, query.url, "http:") and !std.mem.startsWith(u8, query.url, "https:")) {
            return error.TypeError;
        }
        const arena = item.job.exec.arena;
        item.record.url = try arena.dupe(u8, query.url);
        item.record.method = "GET";
        item.record.request_headers = try dupePairs(arena, query.headers);
    }

    fn setResponse(item: *Item, response: *Response) !void {
        const exec = item.job.exec;
        const local = exec.context.local orelse return error.NotHandled;
        if (response._status == 206 or response.getBodyUsed()) return error.TypeError;
        const headers = try pairsOf(response._headers, exec.arena);
        if (headerValue(headers, "vary")) |vary| {
            if (std.mem.indexOfScalar(u8, vary, '*') != null) return error.TypeError;
        }
        item.record.status = response._status;
        item.record.status_text = try exec.arena.dupe(u8, response._status_text);
        item.record.response_url = try exec.arena.dupe(u8, response._url);
        item.record.type = response._type;
        item.record.redirected = response._is_redirected;
        item.record.headers = try dupePairs(exec.arena, headers);
        item.record.body = "";

        const body = try response.arrayBuffer(exec);
        _ = try body.thenAndCatch(
            local.newCallback(bodyRead, item),
            local.newCallback(itemRejected, item),
        );
    }

    fn fetched(item: *Item, response: *Response) void {
        const job = item.job;
        if (job.failed) return;
        if (!response.isOK()) return job.fail(.{ .type_error = "Request failed" });
        setResponse(item, response) catch job.fail(.{ .type_error = "The response cannot be cached" });
    }

    fn bodyRead(item: *Item, bytes: []const u8) void {
        const job = item.job;
        if (job.failed) return;
        item.record.body = job.exec.arena.dupe(u8, bytes) catch return job.fail(.{ .type_error = "Out of memory" });
        job.pending -= 1;
        if (job.pending == 0) job.commit();
    }

    fn itemRejected(item: *Item, _: js.Value) void {
        item.job.fail(.{ .type_error = "Failed to fetch" });
    }

    fn fail(self: *Job, reason: js.PromiseResolver.RejectError) void {
        if (self.failed) return;
        self.failed = true;
        const local = self.exec.context.local orelse return;
        local.toLocal(self.resolver).rejectError("Cache write", reason);
    }

    fn commit(self: *Job) void {
        const local = self.exec.context.local orelse return;
        const store = storeOf(self.exec);
        if (!self.data.deleted) {
            for (self.items) |item| {
                store.put(allocatorOf(self.exec), self.data, item.record) catch {
                    return self.fail(.{ .dom_exception = .{ .err = error.QuotaExceeded } });
                };
            }
        }
        local.toLocal(self.resolver).resolve("Cache write", js.Undefined{});
    }
};

pub fn registerTypes() []const type {
    return &.{ CacheStorage, Cache };
}

pub const Cache = struct {
    _data: *CacheData,

    pub fn put(self: *Cache, input: Request.Input, response: *Response, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const query = try Query.from(input, exec);
        const resolver = local.createPromiseResolver();
        const job = try Job.create(self._data, 1, resolver, exec);
        const item = &job.items[0];
        Job.setRequest(item, query) catch {
            job.fail(.{ .type_error = "Only GET requests for HTTP(S) URLs can be cached" });
            return resolver.promise();
        };
        Job.setResponse(item, response) catch {
            job.fail(.{ .type_error = "The response is partial, varies on everything or was already read" });
        };
        return resolver.promise();
    }

    pub fn add(self: *Cache, input: Request.Input, exec: *const Execution) !js.Promise {
        return self.addAll(&.{input}, exec);
    }

    pub fn addAll(self: *Cache, inputs: []const Request.Input, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const resolver = local.createPromiseResolver();
        if (inputs.len == 0) {
            resolver.resolve("Cache.addAll", js.Undefined{});
            return resolver.promise();
        }
        const job = try Job.create(self._data, inputs.len, resolver, exec);
        // Reject unusable requests before anything is fetched.
        for (inputs, job.items) |input, *item| {
            Job.setRequest(item, try Query.from(input, exec)) catch {
                job.fail(.{ .type_error = "Only GET requests for HTTP(S) URLs can be cached" });
                return resolver.promise();
            };
        }
        for (inputs, job.items) |input, *item| {
            const fetched = try Fetch.init(input, null, exec);
            _ = try fetched.thenAndCatch(
                local.newCallback(Job.fetched, item),
                local.newCallback(Job.itemRejected, item),
            );
        }
        return resolver.promise();
    }

    pub fn match(self: *Cache, input: Request.Input, options_: ?QueryOptions, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const query = try Query.from(input, exec);
        for (self._data.entries.items) |entry| {
            if (query.matches(&entry.record, options_ orelse .{})) {
                return local.resolvePromise(try toResponse(&entry.record, exec));
            }
        }
        return local.resolvePromise(js.Undefined{});
    }

    pub fn matchAll(self: *Cache, input: ?Request.Input, options_: ?QueryOptions, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const query: ?Query = if (input) |value| try Query.from(value, exec) else null;
        var found: std.ArrayList(*Response) = .empty;
        for (self._data.entries.items) |entry| {
            if (query == null or query.?.matches(&entry.record, options_ orelse .{})) {
                try found.append(exec.call_arena, try toResponse(&entry.record, exec));
            }
        }
        return local.resolvePromise(found.items);
    }

    pub fn keys(self: *Cache, input: ?Request.Input, options_: ?QueryOptions, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const query: ?Query = if (input) |value| try Query.from(value, exec) else null;
        var found: std.ArrayList(*Request) = .empty;
        for (self._data.entries.items) |entry| {
            if (query == null or query.?.matches(&entry.record, options_ orelse .{})) {
                try found.append(exec.call_arena, try toRequest(&entry.record, exec));
            }
        }
        return local.resolvePromise(found.items);
    }

    pub fn delete(self: *Cache, input: Request.Input, options_: ?QueryOptions, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const query = try Query.from(input, exec);
        var removed = false;
        var i = self._data.entries.items.len;
        while (i > 0) {
            i -= 1;
            if (query.matches(&self._data.entries.items[i].record, options_ orelse .{})) {
                storeOf(exec).remove(allocatorOf(exec), self._data, i);
                removed = true;
            }
        }
        return local.resolvePromise(removed);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Cache);
        pub const Meta = struct {
            pub const name = "Cache";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const put = bridge.function(Cache.put, .{});
        pub const add = bridge.function(Cache.add, .{});
        pub const addAll = bridge.function(Cache.addAll, .{});
        pub const match = bridge.function(Cache.match, .{});
        pub const matchAll = bridge.function(Cache.matchAll, .{});
        pub const keys = bridge.function(Cache.keys, .{});
        pub const delete = bridge.function(Cache.delete, .{});
    };
};

pub const CacheStorage = struct {
    _pad: bool = false,

    pub fn open(_: *const CacheStorage, name: []const u8, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const origin = originOf(exec) orelse
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
        const data = try storeOf(exec).open(allocatorOf(exec), origin, name);
        return local.resolvePromise(try exec._factory.create(Cache{ ._data = data }));
    }

    pub fn has(_: *const CacheStorage, name: []const u8, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const origin = originOf(exec) orelse return local.resolvePromise(false);
        return local.resolvePromise(storeOf(exec).find(origin, name) != null);
    }

    pub fn keys(_: *const CacheStorage, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        var names: std.ArrayList([]const u8) = .empty;
        if (originOf(exec)) |origin| {
            for (storeOf(exec).caches.items) |data| {
                if (!data.deleted and std.mem.eql(u8, data.origin, origin)) try names.append(exec.call_arena, data.name);
            }
        }
        return local.resolvePromise(names.items);
    }

    pub fn delete(_: *const CacheStorage, name: []const u8, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const store = storeOf(exec);
        const origin = originOf(exec) orelse return local.resolvePromise(false);
        const data = store.find(origin, name) orelse return local.resolvePromise(false);
        store.clear(allocatorOf(exec), data);
        data.deleted = true;
        return local.resolvePromise(true);
    }

    pub fn match(_: *const CacheStorage, input: Request.Input, options_: ?QueryOptions, exec: *const Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const options = options_ orelse QueryOptions{};
        const query = try Query.from(input, exec);
        if (originOf(exec)) |origin| {
            for (storeOf(exec).caches.items) |data| {
                if (data.deleted or !std.mem.eql(u8, data.origin, origin)) continue;
                if (options.cacheName) |name| if (!std.mem.eql(u8, data.name, name)) continue;
                for (data.entries.items) |entry| {
                    if (query.matches(&entry.record, options)) {
                        return local.resolvePromise(try toResponse(&entry.record, exec));
                    }
                }
            }
        }
        return local.resolvePromise(js.Undefined{});
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CacheStorage);
        pub const Meta = struct {
            pub const name = "CacheStorage";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
            pub const empty_with_no_proto = true;
        };
        pub const open = bridge.function(CacheStorage.open, .{});
        pub const has = bridge.function(CacheStorage.has, .{});
        pub const keys = bridge.function(CacheStorage.keys, .{});
        pub const delete = bridge.function(CacheStorage.delete, .{});
        pub const match = bridge.function(CacheStorage.match, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: offline storage" {
    try testing.htmlRunner("regression/offline_storage_truthful.html", .{});
}
