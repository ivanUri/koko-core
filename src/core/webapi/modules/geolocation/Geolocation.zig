// https://w3c.github.io/geolocation/
//
// Koko has no positioning hardware. The only position source is the host
// emulation override (CDP `Emulation.setGeolocationOverride`), and there is no
// user to answer a permission prompt, so any state other than "granted" is a
// denial.
//
// Limits: PositionOptions are ignored (a fix is either immediately available or
// never), and a watch delivers once; later override changes are not observed.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const Permissions = @import("../permissions/Permissions.zig");
const EmulationState = @import("../../../browser/EmulationState.zig");
const RealmLifecycleKernel = @import("../../../../runtime/RealmLifecycleKernel.zig");
const RC = @import("../../../../support/rc.zig").RC;
const log = @import("../../../../support/log.zig");
const milliTimestamp = @import("../../../../support/datetime.zig").milliTimestamp;

const Allocator = std.mem.Allocator;

pub fn registerTypes() []const type {
    return &.{ Geolocation, GeolocationPosition, GeolocationCoordinates, GeolocationPositionError };
}

const Geolocation = @This();

_last_watch_id: u31 = 0,
/// Watches whose delivery task is still queued. The task owns the Request; this
/// only lets clearWatch reach it.
_watches: std.AutoHashMapUnmanaged(u31, *Request) = .{},

pub fn getCurrentPosition(_: *Geolocation, success: js.Function.Temp, failure: ?js.Function.Temp, frame: *Frame) !void {
    _ = try createRequest(success, failure, frame);
}

pub fn watchPosition(self: *Geolocation, success: js.Function.Temp, failure: ?js.Function.Temp, frame: *Frame) !u32 {
    const id = self._last_watch_id +% 1;
    try self._watches.ensureUnusedCapacity(frame.arena, 1);

    const request = try createRequest(success, failure, frame);
    self._last_watch_id = id;
    request.geolocation = self;
    request.watch_id = id;
    self._watches.putAssumeCapacity(id, request);
    return id;
}

pub fn clearWatch(self: *Geolocation, id: i32) void {
    if (id <= 0) return;
    const entry = self._watches.fetchRemove(@intCast(id)) orelse return;
    entry.value.cleared = true;
}

fn createRequest(success: js.Function.Temp, failure: ?js.Function.Temp, frame: *Frame) !*Request {
    errdefer {
        success.release();
        if (failure) |cb| cb.release();
    }

    const arena = try frame.getArena(.tiny, "Geolocation.request");
    errdefer frame.releaseArena(arena);

    const request = try arena.create(Request);
    request.* = .{
        .frame = frame,
        .arena = arena,
        .success = success,
        .failure = failure,
        .task_owner = frame.js.execution.captureTaskOwner(),
    };
    try frame.js.scheduler.add(request, Request.run, 0, .{
        .name = "Geolocation.deliver",
        .finalizer = Request.finalize,
    });
    return request;
}

const Outcome = union(enum) {
    position: EmulationState.Geolocation,
    failure: struct { code: u16, message: []const u8 },
};

fn resolveOutcome(secure: bool, permission: []const u8, override: ?EmulationState.Geolocation) Outcome {
    if (!secure) {
        return .{ .failure = .{ .code = GeolocationPositionError.permission_denied, .message = "Only secure origins are allowed" } };
    }
    if (!std.mem.eql(u8, permission, "granted")) {
        return .{ .failure = .{ .code = GeolocationPositionError.permission_denied, .message = "User denied Geolocation" } };
    }
    const position = override orelse {
        return .{ .failure = .{ .code = GeolocationPositionError.position_unavailable, .message = "Position unavailable" } };
    };
    return .{ .position = position };
}

/// One pending delivery. Exactly one of `run` or `finalize` releases it.
const Request = struct {
    frame: *Frame,
    arena: Allocator,
    success: js.Function.Temp,
    failure: ?js.Function.Temp,
    task_owner: RealmLifecycleKernel.TaskOwner,
    geolocation: ?*Geolocation = null,
    watch_id: u31 = 0,
    cleared: bool = false,

    fn release(self: *Request) void {
        self.success.release();
        if (self.failure) |cb| cb.release();
        self.frame.releaseArena(self.arena);
    }

    /// Realm teardown. Leaves `_watches` alone: no script can reach it anymore.
    fn finalize(ctx: *anyopaque) void {
        const self: *Request = @ptrCast(@alignCast(ctx));
        self.release();
    }

    fn run(ctx: *anyopaque) !?u32 {
        const self: *Request = @ptrCast(@alignCast(ctx));
        const exec = &self.frame.js.execution;

        const stale = exec.isTaskOwnerStale(self.task_owner);
        if (!self.cleared and !stale) {
            // Transient JS gate: keep the request and retry.
            exec.validateJsEntry(.allow_draining, .timer) catch return 1;
        }

        // Unregister before script runs, so clearWatch from inside the
        // callback cannot reach a released request.
        if (!self.cleared) {
            if (self.geolocation) |geolocation| {
                _ = geolocation._watches.remove(self.watch_id);
            }
        }

        defer self.release();
        if (self.cleared or stale) return null;

        var scope: js.Local.Scope = undefined;
        self.frame.js.localScope(&scope);
        defer scope.deinit();

        const emulation = self.frame._session.emulation;
        const outcome = resolveOutcome(
            self.frame.isSecureContext(),
            Permissions.permissionState("geolocation", self.frame),
            if (emulation) |em| em.geolocation else null,
        );

        switch (outcome) {
            .position => |fix| {
                const position = try GeolocationPosition.init(fix, self.frame);
                defer position.releaseRef(self.frame._page);
                invoke(&scope.local, self.frame, self.success, .{position});
            },
            .failure => |failure| if (self.failure) |callback| {
                const position_error = try GeolocationPositionError.init(failure.code, failure.message, self.frame);
                defer position_error.releaseRef(self.frame._page);
                invoke(&scope.local, self.frame, callback, .{position_error});
            },
        }

        const env = scope.local.ctx.env;
        env.drainAllRealmMicrotasks();
        env.performMicrotaskCheckpointFp(scope.local.ctx);
        env.runMicrotasks(.timer_callback);
        return null;
    }
};

/// An exception thrown by a callback is reported, never propagated to the task.
fn invoke(local: *const js.Local, frame: *Frame, callback: js.Function.Temp, args: anytype) void {
    var caught: js.TryCatch.Caught = undefined;
    local.toLocal(callback).tryCall(void, args, &caught) catch |err| {
        if (err != error.JsException) {
            log.warn(.js, "geolocation callback", .{ .err = err });
            return;
        }
        const exception = caught.exception_value orelse return;
        const message = caught.exception orelse "Uncaught exception";
        frame.window.reportUncaughtException(exception, message, frame.url, caught.line orelse 0, 0, frame) catch |report_err| {
            log.warn(.js, "geolocation uncaught", .{ .err = report_err });
        };
    };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Geolocation);

    pub const Meta = struct {
        pub const name = "Geolocation";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const getCurrentPosition = bridge.function(Geolocation.getCurrentPosition, .{});
    pub const watchPosition = bridge.function(Geolocation.watchPosition, .{});
    pub const clearWatch = bridge.function(Geolocation.clearWatch, .{});
};

const GeolocationPosition = struct {
    _rc: RC(u8) = .{},
    _arena: Allocator,
    _coords: *GeolocationCoordinates,
    _timestamp: f64,

    fn init(fix: EmulationState.Geolocation, frame: *Frame) !*GeolocationPosition {
        const coords = try GeolocationCoordinates.init(fix, frame);
        errdefer coords.releaseRef(frame._page);

        const arena = try frame.getArena(.tiny, "GeolocationPosition");
        errdefer frame.releaseArena(arena);

        const self = try arena.create(GeolocationPosition);
        self.* = .{
            ._arena = arena,
            ._coords = coords,
            ._timestamp = @floatFromInt(milliTimestamp(.clock)),
        };
        return self;
    }

    pub fn deinit(self: *GeolocationPosition, page: *Page) void {
        self._coords.releaseRef(page);
        page.releaseArena(self._arena);
    }

    pub fn acquireRef(self: *GeolocationPosition) void {
        self._rc.acquire();
    }

    pub fn releaseRef(self: *GeolocationPosition, page: *Page) void {
        self._rc.release(self, page);
    }

    fn getCoords(self: *const GeolocationPosition) *GeolocationCoordinates {
        return self._coords;
    }

    fn getTimestamp(self: *const GeolocationPosition) f64 {
        return self._timestamp;
    }

    fn toJSON(self: *const GeolocationPosition) struct {
        coords: GeolocationCoordinates.Json,
        timestamp: f64,
    } {
        return .{ .coords = self._coords.toJSON(), .timestamp = self._timestamp };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GeolocationPosition);

        pub const Meta = struct {
            pub const name = "GeolocationPosition";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const coords = bridge.accessor(GeolocationPosition.getCoords, null, .{});
        pub const timestamp = bridge.accessor(GeolocationPosition.getTimestamp, null, .{});
        pub const toJSON = bridge.function(GeolocationPosition.toJSON, .{});
    };
};

const GeolocationCoordinates = struct {
    _rc: RC(u8) = .{},
    _arena: Allocator,
    _fix: EmulationState.Geolocation,

    const Json = struct {
        accuracy: f64,
        latitude: f64,
        longitude: f64,
        altitude: ?f64,
        altitudeAccuracy: ?f64,
        heading: ?f64,
        speed: ?f64,
    };

    fn init(fix: EmulationState.Geolocation, frame: *Frame) !*GeolocationCoordinates {
        const arena = try frame.getArena(.tiny, "GeolocationCoordinates");
        errdefer frame.releaseArena(arena);

        const self = try arena.create(GeolocationCoordinates);
        self.* = .{ ._arena = arena, ._fix = fix };
        return self;
    }

    pub fn deinit(self: *GeolocationCoordinates, page: *Page) void {
        page.releaseArena(self._arena);
    }

    pub fn acquireRef(self: *GeolocationCoordinates) void {
        self._rc.acquire();
    }

    pub fn releaseRef(self: *GeolocationCoordinates, page: *Page) void {
        self._rc.release(self, page);
    }

    fn getAccuracy(self: *const GeolocationCoordinates) f64 {
        return self._fix.accuracy;
    }

    fn getLatitude(self: *const GeolocationCoordinates) f64 {
        return self._fix.latitude;
    }

    fn getLongitude(self: *const GeolocationCoordinates) f64 {
        return self._fix.longitude;
    }

    // The override carries no altitude or motion data.
    fn getUnknown(_: *const GeolocationCoordinates) ?f64 {
        return null;
    }

    fn toJSON(self: *const GeolocationCoordinates) Json {
        return .{
            .accuracy = self._fix.accuracy,
            .latitude = self._fix.latitude,
            .longitude = self._fix.longitude,
            .altitude = null,
            .altitudeAccuracy = null,
            .heading = null,
            .speed = null,
        };
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GeolocationCoordinates);

        pub const Meta = struct {
            pub const name = "GeolocationCoordinates";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const accuracy = bridge.accessor(GeolocationCoordinates.getAccuracy, null, .{});
        pub const latitude = bridge.accessor(GeolocationCoordinates.getLatitude, null, .{});
        pub const longitude = bridge.accessor(GeolocationCoordinates.getLongitude, null, .{});
        pub const altitude = bridge.accessor(GeolocationCoordinates.getUnknown, null, .{});
        pub const altitudeAccuracy = bridge.accessor(GeolocationCoordinates.getUnknown, null, .{});
        pub const heading = bridge.accessor(GeolocationCoordinates.getUnknown, null, .{});
        pub const speed = bridge.accessor(GeolocationCoordinates.getUnknown, null, .{});
        pub const toJSON = bridge.function(GeolocationCoordinates.toJSON, .{});
    };
};

const GeolocationPositionError = struct {
    _rc: RC(u8) = .{},
    _arena: Allocator,
    _code: u16,
    _message: []const u8,

    const permission_denied: u16 = 1;
    const position_unavailable: u16 = 2;
    const timeout: u16 = 3;

    /// `message` must have static lifetime.
    fn init(code: u16, message: []const u8, frame: *Frame) !*GeolocationPositionError {
        const arena = try frame.getArena(.tiny, "GeolocationPositionError");
        errdefer frame.releaseArena(arena);

        const self = try arena.create(GeolocationPositionError);
        self.* = .{ ._arena = arena, ._code = code, ._message = message };
        return self;
    }

    pub fn deinit(self: *GeolocationPositionError, page: *Page) void {
        page.releaseArena(self._arena);
    }

    pub fn acquireRef(self: *GeolocationPositionError) void {
        self._rc.acquire();
    }

    pub fn releaseRef(self: *GeolocationPositionError, page: *Page) void {
        self._rc.release(self, page);
    }

    fn getCode(self: *const GeolocationPositionError) u16 {
        return self._code;
    }

    fn getMessage(self: *const GeolocationPositionError) []const u8 {
        return self._message;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GeolocationPositionError);

        pub const Meta = struct {
            pub const name = "GeolocationPositionError";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const code = bridge.accessor(GeolocationPositionError.getCode, null, .{});
        pub const message = bridge.accessor(GeolocationPositionError.getMessage, null, .{});
        pub const PERMISSION_DENIED = bridge.property(permission_denied, .{ .template = true });
        pub const POSITION_UNAVAILABLE = bridge.property(position_unavailable, .{ .template = true });
        pub const TIMEOUT = bridge.property(timeout, .{ .template = true });
    };
};

test "Geolocation: outcome follows security, permission and override" {
    const fix: EmulationState.Geolocation = .{ .latitude = 10.5, .longitude = 106.5, .accuracy = 1 };

    try std.testing.expectEqual(@as(u16, 1), resolveOutcome(false, "granted", fix).failure.code);
    try std.testing.expectEqual(@as(u16, 1), resolveOutcome(true, "prompt", fix).failure.code);
    try std.testing.expectEqual(@as(u16, 1), resolveOutcome(true, "denied", fix).failure.code);
    try std.testing.expectEqual(@as(u16, 2), resolveOutcome(true, "granted", null).failure.code);
    try std.testing.expectEqual(fix, resolveOutcome(true, "granted", fix).position);
}

const testing = @import("../../../../testing/testing.zig");
test "WebApi: Geolocation without permission" {
    try testing.htmlRunner("geolocation/denied.html", .{});
}

test "WebApi: Geolocation with emulated position" {
    var emulation: EmulationState.State = .{};
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    try emulation.grantPermission(arena.allocator(), "geolocation");
    emulation.geolocation = .{ .latitude = 10.5, .longitude = 106.5, .accuracy = 3 };

    const previous = testing.test_session.emulation;
    testing.test_session.emulation = &emulation;
    defer testing.test_session.emulation = previous;

    try testing.htmlRunner("geolocation/granted.html", .{});
}
