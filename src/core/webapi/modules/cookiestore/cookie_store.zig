// Cookie Store API — window.cookieStore backed by Session.cookie_jar.
// https://cookiestore.spec.whatwg.org/
//
// Architecture: single jar (document.cookie / HTTP / CDP / this API). No second
// store. Change events are derived from jar mutations, so every writer is
// observed. CookieStoreManager (service worker subscriptions) is not provided.

const std = @import("std");
const datetime = @import("../../../../support/datetime.zig");
const js = @import("../../../js/js.zig");
const URL = @import("../../../browser/URL.zig");
const Frame = @import("../../../browser/Frame.zig");
const Cookie = @import("../storage/Cookie.zig");
const EventTarget = @import("../event/EventTarget.zig");

const Allocator = std.mem.Allocator;
const log = @import("../../../../support/log.zig");

pub fn registerTypes() []const type {
    return &.{CookieStore};
}

/// Dictionary returned by cookieStore.get / getAll (CookieListItem).
pub const CookieListItem = struct {
    name: []const u8 = "",
    /// Null only for deletions reported by CookieChangeEvent.
    value: ?[]const u8 = null,
    /// Null for host-only cookies.
    domain: ?[]const u8 = null,
    path: []const u8 = "/",
    /// Milliseconds since the epoch; null for session cookies.
    expires: ?f64 = null,
    secure: bool = false,
    sameSite: []const u8 = "strict",
    partitioned: bool = false,

    /// Copy every borrowed string into `arena`.
    pub fn dupe(self: CookieListItem, arena: Allocator) !CookieListItem {
        var copy = self;
        copy.name = try arena.dupe(u8, self.name);
        copy.value = if (self.value) |v| try arena.dupe(u8, v) else null;
        copy.domain = if (self.domain) |d| try arena.dupe(u8, d) else null;
        copy.path = try arena.dupe(u8, self.path);
        copy.sameSite = try arena.dupe(u8, self.sameSite);
        return copy;
    }

    pub fn fromCookie(c: *const Cookie) CookieListItem {
        return .{
            .name = c.name,
            .value = c.value,
            .domain = if (c.domain.len > 0 and c.domain[0] == '.') c.domain[1..] else null,
            .path = c.path,
            .expires = if (c.expires) |seconds| seconds * std.time.ms_per_s else null,
            .secure = c.secure,
            .sameSite = @tagName(c.same_site),
            .partitioned = c.partitioned,
        };
    }
};

const CookieInit = struct {
    name: ?[]const u8 = null,
    value: ?[]const u8 = null,
    domain: ?[]const u8 = null,
    path: ?[]const u8 = null,
    /// Milliseconds since the epoch.
    expires: ?f64 = null,
    /// Seconds; mutually exclusive with `expires`.
    maxAge: ?i64 = null,
    sameSite: ?[]const u8 = null,
    partitioned: ?bool = null,
};

/// CookieStoreGetOptions
const QueryOptions = struct {
    name: ?[]const u8 = null,
    url: ?[]const u8 = null,
};

const DeleteOptions = struct {
    name: ?[]const u8 = null,
    domain: ?[]const u8 = null,
    path: ?[]const u8 = null,
    partitioned: ?bool = null,
};

const max_name_value_size = 4096;
const max_attribute_size = 1024;

pub const CookieStore = struct {
    _proto: *EventTarget,
    _frame: *Frame,
    _on_change: ?js.Function.Global = null,
    /// Set while registered as a jar observer.
    _jar: ?*Cookie.Jar = null,

    pub fn asEventTarget(self: *CookieStore) *EventTarget {
        return self._proto;
    }

    pub fn startObserving(self: *CookieStore) !void {
        if (self._jar != null) return;
        const jar = &self._frame._session.cookie_jar;
        try jar.addObserver(.{ .ctx = self, .notify = onCookieMutation });
        self._jar = jar;
    }

    pub fn stopObserving(self: *CookieStore) void {
        const jar = self._jar orelse return;
        jar.removeObserver(self);
        self._jar = null;
    }

    /// get(name) or get({ name, url })
    pub fn get(_: *CookieStore, name_or_options: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;
        const query = try parseQuery(local, name_or_options);
        if (query.name == null and query.url == null) {
            return local.rejectPromise(.{ .type_error = "CookieStore.get: a name or url is required" });
        }
        if (query.url) |url| {
            if (!isDocumentUrl(local, frame, url)) {
                return local.rejectPromise(.{ .type_error = "CookieStore.get: url must be the document URL" });
            }
        }

        var matching: std.ArrayList(*const Cookie) = .empty;
        try collect(frame, local.call_arena, &matching);
        for (matching.items) |cookie| {
            if (query.name) |name| {
                if (!std.mem.eql(u8, cookie.name, trimName(name))) continue;
            }
            return local.resolvePromise(CookieListItem.fromCookie(cookie));
        }
        return local.resolvePromise(null);
    }

    /// getAll(), getAll(name) or getAll({ name, url })
    pub fn getAll(_: *CookieStore, name_or_options: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;
        const query = try parseQuery(local, name_or_options);
        if (query.url) |url| {
            if (!isDocumentUrl(local, frame, url)) {
                return local.rejectPromise(.{ .type_error = "CookieStore.getAll: url must be the document URL" });
            }
        }

        var matching: std.ArrayList(*const Cookie) = .empty;
        try collect(frame, local.call_arena, &matching);

        var items: std.ArrayList(CookieListItem) = .empty;
        for (matching.items) |cookie| {
            if (query.name) |name| {
                if (!std.mem.eql(u8, cookie.name, trimName(name))) continue;
            }
            try items.append(local.call_arena, CookieListItem.fromCookie(cookie));
        }
        return local.resolvePromise(items.items);
    }

    /// set(name, value) or set({ name, value, ... })
    pub fn set(_: *CookieStore, name_or_init: js.Value, value_arg: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;

        var init = CookieInit{};
        // The one-argument form takes a dictionary, the two-argument form strings.
        if (value_arg) |value| {
            init.name = try local.jsValueToZig([]const u8, name_or_init);
            init.value = try local.jsValueToZig([]const u8, value);
        } else if (name_or_init.isObject()) {
            init = try local.jsValueToZig(CookieInit, name_or_init);
        }

        const raw_name = init.name orelse return local.rejectPromise(.{ .type_error = "CookieStore.set: name and value are required" });
        const raw_value = init.value orelse return local.rejectPromise(.{ .type_error = "CookieStore.set: name and value are required" });
        const name = trimName(raw_name);
        const value = trimName(raw_value);

        if (validateNameValue(name, value)) |message| {
            return local.rejectPromise(.{ .type_error = message });
        }

        if (init.domain) |domain| {
            if (!isValidAttribute(domain)) return local.rejectPromise(.{ .type_error = "CookieStore.set: invalid domain" });
            if (domain.len > 0 and domain[0] == '.') return local.rejectPromise(.{ .type_error = "CookieStore.set: domain must not start with a dot" });
        }

        var path: []const u8 = init.path orelse "/";
        if (path.len == 0) path = "/";
        if (!isValidAttribute(path) or path[0] != '/') {
            return local.rejectPromise(.{ .type_error = "CookieStore.set: path must start with /" });
        }

        if (init.expires) |expires| {
            if (!std.math.isFinite(expires)) return local.rejectPromise(.{ .type_error = "CookieStore.set: invalid expires" });
            if (init.maxAge != null) return local.rejectPromise(.{ .type_error = "CookieStore.set: expires and maxAge are mutually exclusive" });
        }

        const same_site = if (init.sameSite) |s|
            std.meta.stringToEnum(Cookie.SameSite, s) orelse return local.rejectPromise(.{ .type_error = "CookieStore.set: invalid sameSite" })
        else
            Cookie.SameSite.strict;
        const partitioned = init.partitioned orelse false;

        const cookie_url = frame.cookieURL();
        const top_level_url = frame.topLevelUrl();
        if (Cookie.isThirdPartyContext(top_level_url, cookie_url) and !partitioned) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
        }

        // Every input is delimiter-free here, so the jar's own parser applies
        // the domain, prefix and secure-origin rules without injection risk.
        var line = std.Io.Writer.Allocating.init(local.call_arena);
        const w = &line.writer;
        try w.print("{s}={s}; Path={s}; SameSite={s}", .{ name, value, path, @tagName(same_site) });
        // Cookie Store cookies are Secure. The interface is also exposed to
        // insecure documents here (the spec hides it), which cannot create
        // Secure cookies; theirs are written without the attribute.
        if (URL.isSecureOrigin(cookie_url)) try w.writeAll("; Secure");
        if (init.domain) |domain| try w.print("; Domain={s}", .{domain});
        if (init.maxAge) |max_age| try w.print("; Max-Age={d}", .{max_age});
        if (partitioned) try w.writeAll("; Partitioned");

        const jar = &frame._session.cookie_jar;
        var cookie = Cookie.parse(jar.allocator, cookie_url, line.written()) catch |err| switch (err) {
            error.OutOfMemory => return err,
            else => return local.rejectPromise(.{ .type_error = @errorName(err) }),
        };
        if (init.expires) |expires| {
            cookie.expires = expires / std.time.ms_per_s;
        }

        jar.addWithTopLevel(cookie, @intCast(datetime.timestamp(.clock)), false, top_level_url) catch |err| {
            cookie.deinit();
            return local.rejectPromise(.{ .type_error = @errorName(err) });
        };
        return local.resolvePromise(js.Undefined{});
    }

    /// delete(name) or delete({ name, domain, path, partitioned })
    pub fn delete(_: *CookieStore, name_or_options: js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;

        var options = DeleteOptions{};
        if (name_or_options.isObject()) {
            options = try local.jsValueToZig(DeleteOptions, name_or_options);
        } else {
            options.name = try local.jsValueToZig([]const u8, name_or_options);
        }
        const name = trimName(options.name orelse return local.rejectPromise(.{ .type_error = "CookieStore.delete: name is required" }));

        if (options.domain) |domain| {
            if (domain.len > 0 and domain[0] == '.') return local.rejectPromise(.{ .type_error = "CookieStore.delete: domain must not start with a dot" });
        }
        var path: []const u8 = options.path orelse "/";
        if (path.len == 0) path = "/";
        if (path[0] != '/') {
            return local.rejectPromise(.{ .type_error = "CookieStore.delete: path must start with /" });
        }

        const cookie_url = frame.cookieURL();
        const domain = Cookie.parseDomain(local.call_arena, cookie_url, options.domain) catch |err| switch (err) {
            error.OutOfMemory => return err,
            else => return local.rejectPromise(.{ .type_error = @errorName(err) }),
        };
        frame._session.cookie_jar.deleteScriptCookies(
            name,
            domain,
            path,
            options.partitioned orelse false,
            cookie_url,
            frame.topLevelUrl(),
        );
        return local.resolvePromise(js.Undefined{});
    }

    pub fn getOnChange(self: *const CookieStore) ?js.Function.Global {
        return self._on_change;
    }

    pub fn setOnChange(self: *CookieStore, callback: ?js.Function.Global) void {
        self._on_change = callback;
    }

    // Runs inside a jar mutation: copy what is needed and queue a task. No
    // script may run and the jar must not be touched from here.
    fn onCookieMutation(ctx: *anyopaque, mutation: Cookie.Jar.Mutation) void {
        const self: *CookieStore = @ptrCast(@alignCast(ctx));
        const cookie, const deleted = switch (mutation) {
            .upsert => |c| .{ c, false },
            .delete => |c| .{ c, true },
            .clear => return,
        };

        const frame = self._frame;
        if (!frame.canRunOwnedScheduler()) return;
        const jar = self._jar orelse return;
        if (!jar.isScriptVisible(cookie, frame.cookieURL(), frame.topLevelUrl())) return;

        self.queueChange(cookie, deleted) catch |err| {
            log.warn(.frame, "cookie change dropped", .{ .err = err });
        };
    }

    fn queueChange(self: *CookieStore, cookie: *const Cookie, deleted: bool) !void {
        const frame = self._frame;
        const arena = try frame.getArena(.tiny, "CookieStore.change");
        errdefer frame.releaseArena(arena);

        var item = CookieListItem.fromCookie(cookie);
        if (deleted) item.value = null;

        const task = try arena.create(ChangeTask);
        task.* = .{ .store = self, .arena = arena, .item = try item.dupe(arena), .deleted = deleted };
        try frame.js.scheduler.add(task, ChangeTask.run, 0, .{
            .name = "CookieStore.change",
            .finalizer = ChangeTask.finalize,
        });
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(CookieStore);
        pub const Meta = struct {
            pub const name = "CookieStore";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const get = bridge.function(CookieStore.get, .{});
        pub const set = bridge.function(CookieStore.set, .{});
        pub const delete = bridge.function(CookieStore.delete, .{});
        pub const getAll = bridge.function(CookieStore.getAll, .{});
        pub const onchange = bridge.accessor(CookieStore.getOnChange, CookieStore.setOnChange, .{});
    };
};

/// One queued "change" event. Owns its arena until it runs or is cancelled.
const ChangeTask = struct {
    store: *CookieStore,
    arena: Allocator,
    item: CookieListItem,
    deleted: bool,

    fn run(ctx: *anyopaque) !?u32 {
        const self: *ChangeTask = @ptrCast(@alignCast(ctx));
        const store = self.store;
        const frame = store._frame;
        defer frame.releaseArena(self.arena);

        const target = store.asEventTarget();
        if (!frame._event_manager.hasDirectListeners(target, "change", store._on_change)) {
            return null;
        }

        const items: []const CookieListItem = (&self.item)[0..1];
        const event = try CookieChangeEvent.initTrusted(
            if (self.deleted) &.{} else items,
            if (self.deleted) items else &.{},
            frame,
        );
        try frame._event_manager.dispatchDirect(target, event.asEvent(), store._on_change, .{ .context = "CookieStore change" });
        return null;
    }

    fn finalize(ctx: *anyopaque) void {
        const self: *ChangeTask = @ptrCast(@alignCast(ctx));
        self.store._frame.releaseArena(self.arena);
    }
};

const CookieChangeEvent = @import("../event/CookieChangeEvent.zig");

fn parseQuery(local: *const js.Local, name_or_options: ?js.Value) !QueryOptions {
    const value = name_or_options orelse return .{};
    if (value.isNullOrUndefined()) return .{};
    if (value.isObject()) return local.jsValueToZig(QueryOptions, value);
    return .{ .name = try local.jsValueToZig([]const u8, value) };
}

/// In a window, the `url` option may only name the document itself.
fn isDocumentUrl(local: *const js.Local, frame: *Frame, url: []const u8) bool {
    const resolved = URL.resolve(local.call_arena, frame.url, url, .{}) catch return false;
    return std.mem.eql(u8, withoutFragment(resolved), withoutFragment(frame.url));
}

fn withoutFragment(url: []const u8) []const u8 {
    return url[0 .. std.mem.indexOfScalar(u8, url, '#') orelse url.len];
}

fn collect(frame: *Frame, arena: Allocator, out: *std.ArrayList(*const Cookie)) !void {
    const cookie_url = frame.cookieURL();
    try frame._session.cookie_jar.collectMatching(arena, cookie_url, .{
        .is_http = false,
        .origin_url = cookie_url,
        .top_level_url = frame.topLevelUrl(),
    }, out);
}

fn trimName(str: []const u8) []const u8 {
    return std.mem.trim(u8, str, " \t");
}

/// No delimiter or control byte that could change the meaning of a cookie line.
fn isValidAttribute(str: []const u8) bool {
    if (str.len > max_attribute_size) return false;
    for (str) |c| {
        if (c == ';' or c == 0x7f or (c < 0x20 and c != '\t')) return false;
    }
    return true;
}

/// Returns the TypeError message for a name/value pair the spec rejects.
fn validateNameValue(name: []const u8, value: []const u8) ?[]const u8 {
    if (name.len + value.len > max_name_value_size) return "CookieStore.set: cookie too large";
    for ([_][]const u8{ name, value }) |part| {
        for (part) |c| {
            if (c == ';' or c == 0x7f or (c < 0x20 and c != '\t')) return "CookieStore.set: invalid character";
        }
    }
    if (std.mem.indexOfScalar(u8, name, '=') != null) return "CookieStore.set: name must not contain =";
    if (name.len == 0) {
        if (value.len == 0) return "CookieStore.set: name and value are both empty";
        if (std.mem.indexOfScalar(u8, value, '=') != null) return "CookieStore.set: a nameless value must not contain =";
    }
    return null;
}

const testing = @import("../../../../testing/testing.zig");
test "WebApi: CookieStore EventTarget" {
    try testing.htmlRunner("cookie_store_event_target.html", .{});
}

test "WebApi: CookieStore" {
    try testing.htmlRunner("cookie_store/cookie_store.html", .{});
}
