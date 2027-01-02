// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

//! Service workers: registration and the install/activate lifecycle.
//!
//! Ownership: the *registration* (scope -> script URL) belongs to the Session
//! and survives navigation. The running worker belongs to one Page and is
//! destroyed with it; a later page restarts it from the registration, which the
//! specification permits since a user agent may terminate a service worker at
//! any time.
//!
//! Known limits: fetch events are not dispatched, registrations are not
//! persisted to disk, each page runs its own instance, and there is no update
//! check or waiting state.

const std = @import("std");
const js = @import("../../../js/js.zig");
const URL = @import("../../../browser/URL.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const Session = @import("../../../browser/Session.zig");
const EventTarget = @import("../event/EventTarget.zig");
const Event = @import("../event/Event.zig");
const ExtendableEvent = @import("../event/ExtendableEvent.zig");
const Worker = @import("Worker.zig");
const WorkerGlobalScope = @import("WorkerGlobalScope.zig");
const log = @import("../../../../support/log.zig");
const Allocator = std.mem.Allocator;

const State = enum {
    loading,
    installing,
    installed,
    activating,
    activated,
    redundant,
};

/// What the next task on the registering frame has to do.
const PageStep = enum { none, announce, installed, activated, redundant };

pub const ServiceWorkerRuntime = struct {
    arena: Allocator,
    session: *Session,
    page: *Page,
    frame: *Frame,
    scope: [:0]const u8,
    script_url: [:0]const u8,
    host: *Worker,
    registration: *ServiceWorkerRegistration,
    worker: *ServiceWorker,
    clients: *Clients,
    state: State = .loading,
    /// Restarted from an existing registration: no install or activate events.
    restored: bool,
    unregistered: bool = false,
    /// The registering frame is gone and the worker realm has been shut down.
    /// Script objects may still point here until the page is destroyed.
    detached: bool = false,
    claimed: bool = false,

    register_resolvers: std.ArrayList(js.PromiseResolver.Global) = .empty,
    page_step: PageStep = .none,

    // Lifetime extension of the install or activate event in flight.
    awaiting_extensions: bool = false,
    dispatching: bool = false,
    pending_extensions: u32 = 0,
    extension_rejected: bool = false,

    fn create(
        frame: *Frame,
        script_url: []const u8,
        scope: []const u8,
        script_type: Worker.WorkerType,
        restored: bool,
    ) !*ServiceWorkerRuntime {
        const session = frame._session;
        const arena = try session.getArena(.large, "ServiceWorkerRuntime");
        errdefer session.releaseArena(arena);

        const self = try arena.create(ServiceWorkerRuntime);
        self.* = .{
            .arena = arena,
            .session = session,
            .page = frame._page,
            .frame = frame,
            .scope = try arena.dupeSentinel(u8, scope, 0),
            .script_url = try arena.dupeSentinel(u8, script_url, 0),
            .host = undefined,
            .registration = undefined,
            .worker = undefined,
            .clients = try frame._factory.create(Clients{ ._runtime = self }),
            .restored = restored,
        };
        self.worker = try frame._factory.eventTarget(ServiceWorker{ ._proto = undefined, ._runtime = self });
        self.registration = try frame._factory.eventTarget(ServiceWorkerRegistration{ ._proto = undefined, ._runtime = self });

        try session._service_workers.ensureUnusedCapacity(session.arena, 1);
        self.host = try Worker.initHost(
            self.script_url,
            .{ .type = script_type },
            frame,
            .service,
            onScriptReady,
            onScriptError,
        );
        self.host._service_runtime = self;
        session._service_workers.appendAssumeCapacity(self);
        return self;
    }

    /// Called while `frame` can still be entered, before its context goes away.
    /// An installation cut short this way registers nothing.
    pub fn detach(self: *ServiceWorkerRuntime) void {
        if (self.detached) return;
        self.detached = true;
        if (!self.restored and self.state != .activated) self.forgetRegistration();
        self.register_resolvers.clearRetainingCapacity();
        self.host.shutdownHost(self.session);
    }

    /// Only called by Session while tearing the owning page down.
    pub fn destroy(self: *ServiceWorkerRuntime) void {
        self.host.deinitForSession(self.session);
        self.session.releaseArena(self.arena);
    }

    fn usable(self: *const ServiceWorkerRuntime) bool {
        return !self.detached and !self.unregistered and self.state != .redundant;
    }

    fn activeWorker(self: *ServiceWorkerRuntime) ?*ServiceWorker {
        // A restored registration is already active while its script reloads.
        if (self.restored and self.state == .loading) return self.worker;
        return switch (self.state) {
            .activating, .activated => self.worker,
            else => null,
        };
    }

    fn onScriptReady(host: *Worker) void {
        const self: *ServiceWorkerRuntime = @ptrCast(@alignCast(host._service_runtime.?));
        if (host._script_threw) return self.scriptFailed();
        if (self.restored) {
            self.state = .activated;
            self.schedulePageStep(.activated);
            return;
        }
        self.state = .installing;
        self.schedulePageStep(.announce);
    }

    fn onScriptError(host: *Worker, _: []const u8) void {
        const self: *ServiceWorkerRuntime = @ptrCast(@alignCast(host._service_runtime.?));
        self.scriptFailed();
    }

    fn scriptFailed(self: *ServiceWorkerRuntime) void {
        self.state = .redundant;
        self.forgetRegistration();
        self.schedulePageStep(.redundant);
    }

    /// Leaves a registration that has since been replaced by another script.
    fn forgetRegistration(self: *ServiceWorkerRuntime) void {
        const records = &self.session._service_worker_registrations;
        const record = records.get(self.scope) orelse return;
        if (std.mem.eql(u8, record.script_url, self.script_url)) _ = records.remove(self.scope);
    }

    // Page-facing work runs as a task on the registering frame, worker events as
    // a task on the worker scheduler, so neither realm is entered re-entrantly.
    // Both schedulers are reset before this runtime is released.
    fn schedulePageStep(self: *ServiceWorkerRuntime, step: PageStep) void {
        if (self.detached or !self.frame.canRunOwnedScheduler()) return;
        self.page_step = step;
        self.frame.js.scheduler.add(self, runPageStep, 0, .{
            .name = "ServiceWorker.page",
            .low_priority = false,
        }) catch |err| log.warn(.browser, "ServiceWorker page step", .{ .err = err });
    }

    fn scheduleWorkerEvent(self: *ServiceWorkerRuntime) !void {
        try self.host._worker_scope.js.scheduler.add(self, runWorkerEvent, 0, .{
            .name = "ServiceWorker.lifecycle",
            .low_priority = false,
        });
    }

    fn runPageStep(ctx: *anyopaque) !?u32 {
        const self: *ServiceWorkerRuntime = @ptrCast(@alignCast(ctx));
        const step = self.page_step;
        self.page_step = .none;
        if (!self.frame.realmReadyForExternalObservers()) return null;

        var ls: js.Local.Scope = undefined;
        self.frame.js.localScope(&ls);
        defer ls.deinit();

        switch (step) {
            .none => {},
            .announce => {
                for (self.register_resolvers.items) |resolver| {
                    resolver.local(&ls.local).resolve("ServiceWorker.register", self.registration);
                }
                self.register_resolvers.clearRetainingCapacity();
                try fire(self.frame, self.registration._proto, "updatefound", self.registration._on_update_found);
                try self.scheduleWorkerEvent();
            },
            .installed => {
                self.state = .installed;
                try self.fireStateChange();
                self.state = .activating;
                try self.fireStateChange();
                try self.scheduleWorkerEvent();
            },
            .activated => {
                if (!self.restored) {
                    self.state = .activated;
                    try self.fireStateChange();
                }
                self.resolveReady();
            },
            .redundant => {
                for (self.register_resolvers.items) |resolver| {
                    resolver.local(&ls.local).rejectError("ServiceWorker.register", .{
                        .type_error = "Failed to register a ServiceWorker: the script could not be evaluated",
                    });
                }
                self.register_resolvers.clearRetainingCapacity();
                try self.fireStateChange();
            },
        }
        return null;
    }

    fn fireStateChange(self: *ServiceWorkerRuntime) !void {
        try fire(self.frame, self.worker._proto, "statechange", self.worker._on_state_change);
    }

    fn runWorkerEvent(ctx: *anyopaque) !?u32 {
        const self: *ServiceWorkerRuntime = @ptrCast(@alignCast(ctx));
        const scope = self.host._worker_scope;
        const installing = self.state == .installing;
        if (!installing and self.state != .activating) return null;

        var ls: js.Local.Scope = undefined;
        scope.js.localScope(&ls);
        defer ls.deinit();

        const event = try ExtendableEvent.initTrusted(
            if (installing) comptime .wrap("install") else comptime .wrap("activate"),
            self.page,
        );
        event._runtime = self;

        self.awaiting_extensions = true;
        self.extension_rejected = false;
        self.dispatching = true;
        scope.dispatch(
            scope.asEventTarget(),
            event.asEvent(),
            if (installing) scope._on_install else scope._on_activate,
            .{ .context = "ServiceWorker lifecycle" },
        ) catch |err| log.warn(.browser, "ServiceWorker lifecycle dispatch", .{ .err = err });
        self.dispatching = false;
        self.finishExtensions();
        return null;
    }

    /// Advances the lifecycle once the event is dispatched and every promise
    /// given to waitUntil() has settled.
    fn finishExtensions(self: *ServiceWorkerRuntime) void {
        if (!self.awaiting_extensions or self.dispatching or self.pending_extensions != 0) return;
        self.awaiting_extensions = false;

        if (self.state == .installing) {
            if (self.extension_rejected) {
                self.state = .redundant;
                self.forgetRegistration();
                self.schedulePageStep(.redundant);
                return;
            }
            self.schedulePageStep(.installed);
            return;
        }
        // A rejected activate promise does not stop activation.
        self.schedulePageStep(.activated);
    }

    pub fn extendLifetime(self: *ServiceWorkerRuntime, value: js.Value, local: *const js.Local) !void {
        if (!self.awaiting_extensions) return error.InvalidStateError;
        const promise = if (value.isPromise()) value.toPromise() else try local.resolvePromise(value);
        self.pending_extensions += 1;
        errdefer self.pending_extensions -= 1;
        _ = try promise.thenAndCatch(
            local.newCallback(extensionFulfilled, self),
            local.newCallback(extensionRejected, self),
        );
    }

    fn extensionFulfilled(self: *ServiceWorkerRuntime) void {
        self.pending_extensions -= 1;
        self.finishExtensions();
    }

    fn extensionRejected(self: *ServiceWorkerRuntime, _: js.Value) void {
        self.extension_rejected = true;
        self.pending_extensions -= 1;
        self.finishExtensions();
    }

    fn resolveReady(self: *ServiceWorkerRuntime) void {
        for (self.session._service_worker_containers.items) |container| {
            if (container._frame._page == self.page) container.settleReady();
        }
    }

    fn claim(self: *ServiceWorkerRuntime) void {
        if (self.claimed) return;
        self.claimed = true;
        for (self.session._service_worker_containers.items) |container| {
            if (container._frame._page != self.page) continue;
            if (!std.mem.startsWith(u8, container._frame.url, self.scope)) continue;
            container.scheduleControllerChange();
        }
    }
};

fn fire(frame: *Frame, target: *EventTarget, comptime name: []const u8, handler: ?js.Function.Global) !void {
    if (!frame._event_manager.hasDirectListeners(target, name, handler)) return;
    const event = try Event.initTrustedSlice(name, .{}, frame._page);
    try frame._event_manager.dispatchDirect(target, event, handler, .{ .context = "ServiceWorker " ++ name });
}

/// The page's running instance for the registration with the longest scope that
/// prefixes `url`, starting it if only the registration exists.
fn match(frame: *Frame, url: []const u8) !?*ServiceWorkerRuntime {
    var best: ?[]const u8 = null;
    var it = frame._session._service_worker_registrations.keyIterator();
    while (it.next()) |scope| {
        if (!std.mem.startsWith(u8, url, scope.*)) continue;
        if (best == null or scope.len > best.?.len) best = scope.*;
    }
    const scope = best orelse return null;
    return try running(frame, scope);
}

fn running(frame: *Frame, scope: []const u8) !?*ServiceWorkerRuntime {
    const session = frame._session;
    for (session._service_workers.items) |runtime| {
        if (runtime.page == frame._page and runtime.usable() and std.mem.eql(u8, runtime.scope, scope)) {
            return runtime;
        }
    }
    const record = session._service_worker_registrations.get(scope) orelse return null;
    return try ServiceWorkerRuntime.create(frame, record.script_url, scope, record.script_type, true);
}

pub const Registration = struct {
    script_url: []const u8,
    script_type: Worker.WorkerType,
};

pub const ServiceWorkerContainer = struct {
    _proto: *EventTarget,
    _frame: *Frame = undefined,
    _tracked: bool = false,
    _on_controller_change: ?js.Function.Global = null,
    _on_message: ?js.Function.Global = null,
    _ready: ?js.Promise.Global = null,
    _ready_resolver: ?js.PromiseResolver.Global = null,

    pub fn asEventTarget(self: *ServiceWorkerContainer) *EventTarget {
        return self._proto;
    }

    /// Lets the session deliver lifecycle changes to this document.
    pub fn track(self: *ServiceWorkerContainer, frame: *Frame) !void {
        if (self._tracked) return;
        const session = frame._session;
        self._frame = frame;
        try session._service_worker_containers.append(session.arena, self);
        self._tracked = true;
    }

    pub fn getOnControllerChange(self: *const ServiceWorkerContainer) ?js.Function.Global {
        return self._on_controller_change;
    }

    pub fn setOnControllerChange(self: *ServiceWorkerContainer, callback: ?js.Function.Global) void {
        self._on_controller_change = callback;
    }

    pub fn getOnMessage(self: *const ServiceWorkerContainer) ?js.Function.Global {
        return self._on_message;
    }

    pub fn setOnMessage(self: *ServiceWorkerContainer, callback: ?js.Function.Global) void {
        self._on_message = callback;
    }

    pub fn getController(self: *const ServiceWorkerContainer) ?*ServiceWorker {
        const frame = self._frame;
        for (frame._session._service_workers.items) |runtime| {
            if (runtime.page != frame._page or !runtime.claimed or !runtime.usable()) continue;
            if (std.mem.startsWith(u8, frame.url, runtime.scope)) return runtime.activeWorker();
        }
        return null;
    }

    pub fn getReady(self: *ServiceWorkerContainer, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;
        if (self._ready) |ready| return ready.local(local);

        const resolver = local.createPromiseResolver();
        self._ready_resolver = try resolver.persist();
        self._ready = try resolver.promise().persist();
        // Starts a registered but not yet running worker, which settles this.
        if (try match(frame, frame.url)) |runtime| {
            if (runtime.state == .activated) self.settleReady();
        }
        return resolver.promise();
    }

    fn settleReady(self: *ServiceWorkerContainer) void {
        const global = self._ready_resolver orelse return;
        const frame = self._frame;
        if (!frame.realmReadyForExternalObservers()) return;
        for (frame._session._service_workers.items) |runtime| {
            if (runtime.page != frame._page or !runtime.usable() or runtime.state != .activated) continue;
            if (!std.mem.startsWith(u8, frame.url, runtime.scope)) continue;

            var ls: js.Local.Scope = undefined;
            frame.js.localScope(&ls);
            defer ls.deinit();
            self._ready_resolver = null;
            global.local(&ls.local).resolve("ServiceWorker.ready", runtime.registration);
            return;
        }
    }

    fn scheduleControllerChange(self: *ServiceWorkerContainer) void {
        self._frame.js.scheduler.add(self, runControllerChange, 0, .{
            .name = "ServiceWorker.controllerchange",
            .low_priority = false,
        }) catch |err| log.warn(.browser, "ServiceWorker controllerchange", .{ .err = err });
    }

    fn runControllerChange(ctx: *anyopaque) !?u32 {
        const self: *ServiceWorkerContainer = @ptrCast(@alignCast(ctx));
        if (!self._frame.realmReadyForExternalObservers()) return null;
        var ls: js.Local.Scope = undefined;
        self._frame.js.localScope(&ls);
        defer ls.deinit();
        try fire(self._frame, self._proto, "controllerchange", self._on_controller_change);
        return null;
    }

    const RegisterOptions = struct {
        scope: ?[]const u8 = null,
        type: ?Worker.WorkerType = null,
    };

    pub fn register(self: *ServiceWorkerContainer, script_url: []const u8, options_: ?RegisterOptions, frame: *Frame) !js.Promise {
        _ = self;
        const local = frame.js.local orelse return error.NotHandled;
        const options = options_ orelse RegisterOptions{};
        const arena = frame.call_arena;

        if (!frame.isSecureContext()) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
        }
        const script = URL.resolve(arena, frame.url, script_url, .{ .encoding = frame.charset }) catch
            return local.rejectPromise(.{ .type_error = "Failed to register a ServiceWorker: invalid script URL" });
        if (!std.mem.startsWith(u8, script, "http:") and !std.mem.startsWith(u8, script, "https:")) {
            return local.rejectPromise(.{ .type_error = "Failed to register a ServiceWorker: the script URL must be HTTP(S)" });
        }
        const directory = try URL.resolve(arena, script, "./", .{});
        const scope = if (options.scope) |value|
            URL.resolve(arena, frame.url, value, .{ .encoding = frame.charset }) catch
                return local.rejectPromise(.{ .type_error = "Failed to register a ServiceWorker: invalid scope" })
        else
            directory;

        const origin = (try URL.getOrigin(arena, frame.url)) orelse "";
        for ([_][:0]const u8{ script, scope }) |url| {
            const other = (try URL.getOrigin(arena, url)) orelse "";
            if (origin.len == 0 or !std.mem.eql(u8, origin, other)) {
                return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
            }
        }
        // The script's directory is the widest scope it may claim.
        if (!std.mem.startsWith(u8, scope, directory)) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.SecurityError } });
        }

        const session = frame._session;
        const script_type = options.type orelse .classic;
        const known = session._service_worker_registrations.get(scope);
        const same_script = if (known) |record|
            record.script_type == script_type and std.mem.eql(u8, record.script_url, script)
        else
            false;

        const runtime = if (same_script)
            (try running(frame, scope)).?
        else
            try ServiceWorkerRuntime.create(frame, script, scope, script_type, false);

        if (!same_script) {
            // Instances of the replaced script no longer answer for this scope.
            for (session._service_workers.items) |other| {
                if (other != runtime and std.mem.eql(u8, other.scope, scope)) other.unregistered = true;
            }
            try session._service_worker_registrations.put(session.arena, try session.arena.dupe(u8, scope), .{
                .script_url = try session.arena.dupe(u8, script),
                .script_type = script_type,
            });
        }

        if (runtime.state == .loading and !runtime.restored) {
            const resolver = local.createPromiseResolver();
            try runtime.register_resolvers.append(runtime.arena, try resolver.persist());
            return resolver.promise();
        }
        return local.resolvePromise(runtime.registration);
    }

    pub fn getRegistration(_: *ServiceWorkerContainer, client_url: ?[]const u8, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;
        const url = try URL.resolve(frame.call_arena, frame.url, client_url orelse "", .{ .encoding = frame.charset });
        if (try match(frame, url)) |runtime| return local.resolvePromise(runtime.registration);
        return local.resolvePromise(js.Undefined{});
    }

    pub fn getRegistrations(_: *ServiceWorkerContainer, frame: *Frame) !js.Promise {
        const local = frame.js.local orelse return error.NotHandled;
        const origin = (try URL.getOrigin(frame.call_arena, frame.url)) orelse "";
        var found: std.ArrayList(*ServiceWorkerRegistration) = .empty;
        var it = frame._session._service_worker_registrations.keyIterator();
        while (it.next()) |scope| {
            const other = (try URL.getOrigin(frame.call_arena, try frame.call_arena.dupeSentinel(u8, scope.*, 0))) orelse "";
            if (origin.len == 0 or !std.mem.eql(u8, origin, other)) continue;
            if (try running(frame, scope.*)) |runtime| try found.append(frame.call_arena, runtime.registration);
        }
        return local.resolvePromise(found.items);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ServiceWorkerContainer);
        pub const Meta = struct {
            pub const name = "ServiceWorkerContainer";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const oncontrollerchange = bridge.accessor(ServiceWorkerContainer.getOnControllerChange, ServiceWorkerContainer.setOnControllerChange, .{});
        pub const onmessage = bridge.accessor(ServiceWorkerContainer.getOnMessage, ServiceWorkerContainer.setOnMessage, .{});
        pub const controller = bridge.accessor(ServiceWorkerContainer.getController, null, .{});
        pub const ready = bridge.accessor(ServiceWorkerContainer.getReady, null, .{});
        pub const getRegistration = bridge.function(ServiceWorkerContainer.getRegistration, .{});
        pub const getRegistrations = bridge.function(ServiceWorkerContainer.getRegistrations, .{});
        pub const register = bridge.function(ServiceWorkerContainer.register, .{});
    };
};

pub const ServiceWorker = struct {
    _proto: *EventTarget,
    _runtime: *ServiceWorkerRuntime,
    _on_state_change: ?js.Function.Global = null,

    pub fn asEventTarget(self: *ServiceWorker) *EventTarget {
        return self._proto;
    }

    pub fn getScriptURL(self: *const ServiceWorker) []const u8 {
        return self._runtime.script_url;
    }

    pub fn getState(self: *const ServiceWorker) []const u8 {
        const runtime = self._runtime;
        if (runtime.restored and runtime.state == .loading) return "activated";
        return switch (runtime.state) {
            .loading, .installing => "installing",
            .installed => "installed",
            .activating => "activating",
            .activated => "activated",
            .redundant => "redundant",
        };
    }

    pub fn getOnStateChange(self: *const ServiceWorker) ?js.Function.Global {
        return self._on_state_change;
    }

    pub fn setOnStateChange(self: *ServiceWorker, callback: ?js.Function.Global) void {
        self._on_state_change = callback;
    }

    pub fn postMessage(self: *ServiceWorker, message: js.Value, transfer: ?js.Value) !void {
        const runtime = self._runtime;
        if (runtime.detached or runtime.state == .redundant) return;
        try runtime.host.postMessage(message, transfer);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ServiceWorker);
        pub const Meta = struct {
            pub const name = "ServiceWorker";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const scriptURL = bridge.accessor(ServiceWorker.getScriptURL, null, .{});
        pub const state = bridge.accessor(ServiceWorker.getState, null, .{});
        pub const onstatechange = bridge.accessor(ServiceWorker.getOnStateChange, ServiceWorker.setOnStateChange, .{});
        pub const postMessage = bridge.function(ServiceWorker.postMessage, .{ .dom_exception = true });
    };
};

pub const ServiceWorkerRegistration = struct {
    _proto: *EventTarget,
    _runtime: *ServiceWorkerRuntime,
    _on_update_found: ?js.Function.Global = null,

    pub fn asEventTarget(self: *ServiceWorkerRegistration) *EventTarget {
        return self._proto;
    }

    pub fn getScope(self: *const ServiceWorkerRegistration) []const u8 {
        return self._runtime.scope;
    }

    pub fn getUpdateViaCache(_: *const ServiceWorkerRegistration) []const u8 {
        return "imports";
    }

    pub fn getInstalling(self: *const ServiceWorkerRegistration) ?*ServiceWorker {
        if (self._runtime.restored) return null;
        return switch (self._runtime.state) {
            .loading, .installing => self._runtime.worker,
            else => null,
        };
    }

    pub fn getWaiting(self: *const ServiceWorkerRegistration) ?*ServiceWorker {
        return if (self._runtime.state == .installed) self._runtime.worker else null;
    }

    pub fn getActive(self: *const ServiceWorkerRegistration) ?*ServiceWorker {
        return self._runtime.activeWorker();
    }

    pub fn getOnUpdateFound(self: *const ServiceWorkerRegistration) ?js.Function.Global {
        return self._on_update_found;
    }

    pub fn setOnUpdateFound(self: *ServiceWorkerRegistration, callback: ?js.Function.Global) void {
        self._on_update_found = callback;
    }

    pub fn unregister(self: *ServiceWorkerRegistration, exec: *js.Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        const runtime = self._runtime;
        if (runtime.unregistered) return local.resolvePromise(false);
        runtime.unregistered = true;
        runtime.forgetRegistration();
        return local.resolvePromise(true);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(ServiceWorkerRegistration);
        pub const Meta = struct {
            pub const name = "ServiceWorkerRegistration";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const scope = bridge.accessor(ServiceWorkerRegistration.getScope, null, .{});
        pub const updateViaCache = bridge.accessor(ServiceWorkerRegistration.getUpdateViaCache, null, .{});
        pub const installing = bridge.accessor(ServiceWorkerRegistration.getInstalling, null, .{});
        pub const waiting = bridge.accessor(ServiceWorkerRegistration.getWaiting, null, .{});
        pub const active = bridge.accessor(ServiceWorkerRegistration.getActive, null, .{});
        pub const onupdatefound = bridge.accessor(ServiceWorkerRegistration.getOnUpdateFound, ServiceWorkerRegistration.setOnUpdateFound, .{});
        pub const unregister = bridge.function(ServiceWorkerRegistration.unregister, .{});
    };
};

/// The worker's `clients` object. Pages are not enumerable yet.
pub const Clients = struct {
    _runtime: *ServiceWorkerRuntime,

    pub fn claim(self: *Clients, exec: *js.Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        if (self._runtime.activeWorker() == null) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidStateError } });
        }
        self._runtime.claim();
        return local.resolvePromise(js.Undefined{});
    }

    pub fn matchAll(_: *Clients, _: ?js.Value, exec: *js.Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        return local.resolvePromise(local.newArray(0));
    }

    pub fn get(_: *Clients, _: js.Value, exec: *js.Execution) !js.Promise {
        const local = exec.context.local orelse return error.NotHandled;
        return local.resolvePromise(js.Undefined{});
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(Clients);
        pub const Meta = struct {
            pub const name = "Clients";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const claim = bridge.function(Clients.claim, .{});
        pub const matchAll = bridge.function(Clients.matchAll, .{});
        pub const get = bridge.function(Clients.get, .{});
    };
};

// Members of ServiceWorkerGlobalScope. The global object is a
// WorkerGlobalScope, so that is the receiver type.
fn runtimeOf(scope: *WorkerGlobalScope) ?*ServiceWorkerRuntime {
    const runtime = scope._worker._service_runtime orelse return null;
    return @ptrCast(@alignCast(runtime));
}

pub fn getRegistrationForScope(scope: *WorkerGlobalScope) ?*ServiceWorkerRegistration {
    const runtime = runtimeOf(scope) orelse return null;
    return runtime.registration;
}

pub fn getClientsForScope(scope: *WorkerGlobalScope) ?*Clients {
    const runtime = runtimeOf(scope) orelse return null;
    return runtime.clients;
}

/// No version ever waits behind another here, so there is nothing to skip.
pub fn skipWaiting(_: *WorkerGlobalScope, exec: *js.Execution) !js.Promise {
    const local = exec.context.local orelse return error.NotHandled;
    return local.resolvePromise(js.Undefined{});
}

const testing = @import("../../../../testing/testing.zig");
test "WebApi: service worker lifecycle" {
    try testing.htmlRunner("service_worker/lifecycle.html", .{});
}
