// https://w3c.github.io/web-locks/
//
// Locks are arbitrated per (origin, name) among the frames and workers of one
// Page. Locks are not shared between separate Pages (the same scope as
// BroadcastChannel here).
//
// Ownership: a Request lives in the Page frame arena, because promise reactions
// and abort algorithms keep its address for as long as script can reach them.
// Its membership in `Registry.held` / `Registry.pending` is what "holds" or
// "waits for" a lock. A realm teardown removes all of its requests.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Context = @import("../../../js/Context.zig");
const DOMException = @import("../dom/DOMException.zig");
const AbortSignal = @import("../abort/AbortSignal.zig");
const RealmLifecycleKernel = @import("../../../../runtime/RealmLifecycleKernel.zig");
const log = @import("../../../../support/log.zig");

const Allocator = std.mem.Allocator;
const Execution = js.Execution;

const LockManager = @This();

_pad: bool = false,

const Mode = enum { exclusive, shared };

const Options = struct {
    mode: Mode = .exclusive,
    if_available: bool = false,
    steal: bool = false,
    signal: ?*AbortSignal = null,
};

pub fn request(_: *const LockManager, name: []const u8, second: js.Value, third: ?js.Value, exec: *const Execution) !js.Promise {
    const context = exec.context;
    const local = context.local.?;

    var options: Options = .{};
    var callback_value = second;
    if (!second.isFunction()) {
        if (!second.isNullOrUndefined()) {
            if (!second.isObject()) return local.rejectPromise(.{ .type_error = "options must be an object" });
            const object = js.Object{ .local = second.local, .handle = @ptrCast(second.handle) };

            const signal = try object.get("signal");
            if (!signal.isUndefined()) {
                options.signal = signal.toZig(*AbortSignal) catch {
                    return local.rejectPromise(.{ .type_error = "signal must be an AbortSignal" });
                };
            }
            const if_available = try object.get("ifAvailable");
            options.if_available = if_available.toBool();
            const mode = try object.get("mode");
            if (!mode.isUndefined()) {
                options.mode = std.meta.stringToEnum(Mode, try mode.toStringSlice()) orelse {
                    return local.rejectPromise(.{ .type_error = "mode must be 'exclusive' or 'shared'" });
                };
            }
            const steal = try object.get("steal");
            options.steal = steal.toBool();
        }
        callback_value = third orelse return local.rejectPromise(.{ .type_error = "callback is required" });
    }
    if (!callback_value.isFunction()) return local.rejectPromise(.{ .type_error = "callback must be a function" });

    const origin = originOf(context) orelse {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
    };

    if ((name.len > 0 and name[0] == '-') or
        (options.steal and options.if_available) or
        (options.steal and options.mode != .exclusive) or
        (options.signal != null and (options.steal or options.if_available)))
    {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }

    if (options.signal) |signal| {
        if (signal.getAborted()) {
            const resolver = local.createPromiseResolver();
            resolver.reject("web lock aborted", signal.getReasonJs(exec));
            return resolver.promise();
        }
    }

    const page = context.page;
    const arena = page.frame_arena;
    const registry = &page.web_locks;

    const resolver = local.createPromiseResolver();
    const function = js.Function{ .local = callback_value.local, .handle = @ptrCast(callback_value.handle) };

    const self = try arena.create(Request);
    self.* = .{
        .registry = registry,
        .context = context,
        .origin = try arena.dupe(u8, origin),
        .name = try arena.dupe(u8, name),
        .mode = options.mode,
        .client_id = try std.fmt.allocPrint(arena, "koko-{d}", .{context.id}),
        .resolver = try resolver.persist(),
        .task_owner = context.execution.captureTaskOwner(),
        .signal = options.signal,
        .callback = try function.temp(),
    };
    errdefer self.discard();

    try registry.held.ensureUnusedCapacity(arena, registry.pending.items.len + 1);
    try registry.pending.ensureUnusedCapacity(arena, 1);

    if (options.steal) {
        registry.stealFrom(self.origin, self.name);
        registry.pending.insertAssumeCapacity(0, self);
    } else if (options.if_available and !registry.isGrantable(self, registry.pending.items)) {
        self.state = .unavailable;
        try self.schedule(Request.runGrant);
        return resolver.promise();
    } else {
        if (options.signal) |signal| {
            try signal.addAbortAlgorithm(.{ .ctx = self, .run = Request.abort }, arena);
        }
        registry.pending.appendAssumeCapacity(self);
    }

    registry.process();
    return resolver.promise();
}

pub fn query(_: *const LockManager, exec: *const Execution) !js.Promise {
    const context = exec.context;
    const local = context.local.?;
    const origin = originOf(context) orelse {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
    };
    const registry = &context.page.web_locks;
    return local.resolvePromise(Snapshot{
        .held = try snapshotOf(context.call_arena, registry.held.items, origin),
        .pending = try snapshotOf(context.call_arena, registry.pending.items, origin),
    });
}

const LockInfo = struct { name: []const u8, mode: []const u8, clientId: []const u8 };
const Snapshot = struct { held: []const LockInfo, pending: []const LockInfo };

fn snapshotOf(arena: Allocator, requests: []const *Request, origin: []const u8) ![]const LockInfo {
    var list: std.ArrayList(LockInfo) = .empty;
    for (requests) |item| {
        if (!std.mem.eql(u8, item.origin, origin)) continue;
        try list.append(arena, .{ .name = item.name, .mode = @tagName(item.mode), .clientId = item.client_id });
    }
    return list.items;
}

/// Null for an opaque origin, which has no lock manager.
fn originOf(context: *const Context) ?[]const u8 {
    return switch (context.global) {
        .frame => |frame| frame.origin,
        .worker => |worker| worker.origin,
    };
}

pub const Registry = struct {
    held: std.ArrayList(*Request) = .empty,
    /// Request order. Only the oldest entry of a (origin, name) may be granted.
    pending: std.ArrayList(*Request) = .empty,

    /// Called while `context` is being destroyed. Must not enter its JS realm.
    pub fn releaseContext(self: *Registry, context: *const Context) void {
        removeContext(&self.held, context);
        removeContext(&self.pending, context);
        self.process();
    }

    fn removeContext(list: *std.ArrayList(*Request), context: *const Context) void {
        var index: usize = 0;
        while (index < list.items.len) {
            const item = list.items[index];
            if (item.context != context) {
                index += 1;
                continue;
            }
            _ = list.orderedRemove(index);
            item.discard();
        }
    }

    fn isGrantable(self: *const Registry, candidate: *const Request, ahead: []const *Request) bool {
        for (ahead) |other| {
            if (candidate.sameResource(other.origin, other.name)) return false;
        }
        for (self.held.items) |other| {
            if (!candidate.sameResource(other.origin, other.name)) continue;
            if (candidate.mode == .exclusive or other.mode == .exclusive) return false;
        }
        return true;
    }

    /// Grant everything the queue now allows. Capacity of `held` was reserved
    /// when each request was enqueued.
    fn process(self: *Registry) void {
        var index: usize = 0;
        while (index < self.pending.items.len) {
            const item = self.pending.items[index];
            if (!self.isGrantable(item, self.pending.items[0..index])) {
                index += 1;
                continue;
            }
            _ = self.pending.orderedRemove(index);
            item.disarmAbort();
            item.state = .held;
            self.held.appendAssumeCapacity(item);
            item.schedule(Request.runGrant) catch |err| {
                log.err(.js, "web lock grant", .{ .err = err });
                _ = self.held.pop();
                item.discard();
            };
        }
    }

    fn stealFrom(self: *Registry, origin: []const u8, name: []const u8) void {
        var index: usize = 0;
        while (index < self.held.items.len) {
            const item = self.held.items[index];
            if (!item.sameResource(origin, name)) {
                index += 1;
                continue;
            }
            _ = self.held.orderedRemove(index);
            item.discard();
            item.scheduleRejection(.stolen);
        }
    }

    /// Give up a held lock and let waiters in. No-op if already lost.
    fn release(self: *Registry, item: *Request) void {
        if (item.state != .held) return;
        for (self.held.items, 0..) |other, index| {
            if (other != item) continue;
            _ = self.held.orderedRemove(index);
            break;
        }
        item.state = .done;
        self.process();
    }
};

const Request = struct {
    registry: *Registry,
    context: *Context,
    origin: []const u8,
    name: []const u8,
    mode: Mode,
    client_id: []const u8,
    resolver: js.PromiseResolver.Global,
    task_owner: RealmLifecycleKernel.TaskOwner,
    signal: ?*AbortSignal,
    callback: ?js.Function.Temp,
    state: enum { pending, held, unavailable, done } = .pending,
    rejection: enum { stolen, aborted } = .aborted,

    fn sameResource(self: *const Request, origin: []const u8, name: []const u8) bool {
        return std.mem.eql(u8, self.name, name) and std.mem.eql(u8, self.origin, origin);
    }

    fn disarmAbort(self: *Request) void {
        const signal = self.signal orelse return;
        signal.removeAbortAlgorithm(self);
    }

    fn releaseCallback(self: *Request) void {
        const callback = self.callback orelse return;
        self.callback = null;
        callback.release();
    }

    /// The request will never run its callback. The caller removes it from the
    /// registry lists.
    fn discard(self: *Request) void {
        self.disarmAbort();
        self.releaseCallback();
        self.state = .done;
    }

    fn schedule(self: *Request, task: *const fn (*anyopaque) anyerror!?u32) !void {
        try self.context.scheduler.add(self, task, 0, .{ .name = "WebLocks" });
    }

    fn scheduleRejection(self: *Request, rejection: @FieldType(Request, "rejection")) void {
        self.rejection = rejection;
        self.schedule(runRejection) catch |err| {
            log.err(.js, "web lock rejection", .{ .err = err });
        };
    }

    /// AbortSignal algorithm. Only a request that is still waiting can abort.
    fn abort(ptr: *anyopaque) void {
        const self: *Request = @ptrCast(@alignCast(ptr));
        if (self.state != .pending) return;
        for (self.registry.pending.items, 0..) |other, index| {
            if (other != self) continue;
            _ = self.registry.pending.orderedRemove(index);
            break;
        }
        self.state = .done;
        self.releaseCallback();
        self.scheduleRejection(.aborted);
        self.registry.process();
    }

    fn runGrant(ptr: *anyopaque) anyerror!?u32 {
        const self: *Request = @ptrCast(@alignCast(ptr));
        const granted = self.state == .held;
        if (!granted and self.state != .unavailable) return null;

        const exec = &self.context.execution;
        if (exec.isTaskOwnerStale(self.task_owner)) {
            self.registry.release(self);
            self.discard();
            return null;
        }
        exec.validateJsEntry(.allow_draining, .timer) catch return 1;

        var scope: js.Local.Scope = undefined;
        self.context.localScope(&scope);
        defer scope.deinit();
        defer drainMicrotasks(&scope.local);

        self.invoke(&scope.local, granted) catch |err| {
            log.warn(.js, "web lock callback", .{ .err = err });
            self.registry.release(self);
            self.resolver.local(&scope.local).reject("web lock failed", DOMException.init(null, "AbortError"));
        };
        self.releaseCallback();
        return null;
    }

    /// Run the callback. The lock stays held until the value it returns, or the
    /// promise it returns, settles.
    fn invoke(self: *Request, local: *const js.Local, granted: bool) !void {
        const callback = self.callback orelse return error.CallbackReleased;

        var lock: ?*Lock = null;
        if (granted) {
            const created = try self.context.page.frame_arena.create(Lock);
            created.* = .{ ._name = self.name, ._mode = self.mode };
            lock = created;
        }

        var caught: js.TryCatch.Caught = undefined;
        const result = local.toLocal(callback).tryCall(js.Value, .{lock}, &caught) catch |err| {
            if (err != error.JsException) return err;
            const exception = caught.exception_value orelse return err;
            self.registry.release(self);
            self.resolver.local(local).reject("web lock callback threw", exception);
            return;
        };

        const settled = local.createPromiseResolver();
        settled.resolve("web lock callback", result);
        _ = try settled.promise().thenAndCatch(
            local.newCallback(onFulfilled, self),
            local.newCallback(onRejected, self),
        );
    }

    fn onFulfilled(self: *Request, value: js.Value) void {
        // A stolen lock is already `done`; its rejection is queued.
        if (self.state == .done) return;
        const local = self.context.local orelse return;
        self.registry.release(self);
        self.state = .done;
        self.resolver.local(local).resolve("web lock released", value);
    }

    fn onRejected(self: *Request, reason: js.Value) void {
        if (self.state == .done) return;
        const local = self.context.local orelse return;
        self.registry.release(self);
        self.state = .done;
        self.resolver.local(local).reject("web lock released", reason);
    }

    fn runRejection(ptr: *anyopaque) anyerror!?u32 {
        const self: *Request = @ptrCast(@alignCast(ptr));
        const exec = &self.context.execution;
        if (exec.isTaskOwnerStale(self.task_owner)) return null;
        exec.validateJsEntry(.allow_draining, .timer) catch return 1;

        var scope: js.Local.Scope = undefined;
        self.context.localScope(&scope);
        defer scope.deinit();
        const local = &scope.local;
        defer drainMicrotasks(local);

        const resolver = self.resolver.local(local);
        switch (self.rejection) {
            .stolen => resolver.reject("web lock stolen", DOMException.init("Lock broken by another request with the 'steal' option.", "AbortError")),
            .aborted => switch (self.signal.?._reason) {
                .js_val => |value| resolver.reject("web lock aborted", local.toLocal(value)),
                .string => |value| resolver.reject("web lock aborted", local.newString(value).toValue()),
                .null_reason => resolver.reject("web lock aborted", js.Value{ .local = local, .handle = local.isolate.initNull() }),
                .dom_exception => |value| resolver.reject("web lock aborted", value),
                .undefined => resolver.reject("web lock aborted", DOMException.init("The request was aborted.", "AbortError")),
            },
        }
        return null;
    }
};

fn drainMicrotasks(local: *const js.Local) void {
    const env = local.ctx.env;
    env.drainAllRealmMicrotasks();
    env.performMicrotaskCheckpointFp(local.ctx);
    env.runMicrotasks(.timer_callback);
}

pub const Lock = struct {
    _name: []const u8,
    _mode: Mode,

    fn getName(self: *const Lock) []const u8 {
        return self._name;
    }

    fn getMode(self: *const Lock) []const u8 {
        return @tagName(self._mode);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Lock);
        pub const Meta = struct {
            pub const name = "Lock";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const name = bridge.accessor(getName, null, .{});
        pub const mode = bridge.accessor(getMode, null, .{});
    };
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(LockManager);
    pub const Meta = struct {
        pub const name = "LockManager";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };
    pub const request = bridge.function(LockManager.request, .{ .length = 2 });
    pub const query = bridge.function(LockManager.query, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: Web Locks" {
    try testing.htmlRunner("web-locks/web_locks.html", .{});
}
