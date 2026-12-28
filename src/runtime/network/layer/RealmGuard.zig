//! Severs a request from the JavaScript realm that issued it.
//!
//! The callbacks of a script-initiated request (fetch, XHR, EventSource) point
//! into the realm's Context. A request can outlive that Context: it may be
//! parked in a layer (robots.txt, interception), sit in a transport queue, or
//! be `keepalive`. The guard is the innermost wrapper around the caller's
//! callbacks, so it covers every place a request can wait. Once released, the
//! caller has received its one terminal shutdown callback (or already had a
//! terminal one) and nothing reaches the caller again.

const std = @import("std");

const HttpClient = @import("../../../core/browser/HttpClient.zig");
const http = @import("../http.zig");
const Forward = @import("Forward.zig");

const Request = HttpClient.Request;
const Response = HttpClient.Response;
const Transfer = HttpClient.Transfer;

const RealmGuard = @This();

const RebuildFn = *const fn (ctx: *anyopaque, transfer: *Transfer, conn: *http.Connection) anyerror!void;
const RefreshFn = *const fn (ctx: *anyopaque, transfer: *Transfer, prior_url: [:0]const u8) anyerror!void;

// Identities are compared, never dereferenced.
/// The script realm, for requests whose callbacks point into its Context.
realm: ?*const anyopaque,
/// The caller's context pointer and the document the request belongs to.
owner: ?*anyopaque,
attribution: ?*anyopaque,
frame_id: u32,
// What an abort policy needs to decide whether this request is cancelled.
resource_type: HttpClient.RequestParams.ResourceType,
protect_from_abort: bool,
/// A keepalive request keeps running on the network after release.
keepalive: bool,
forward: Forward,
redirect_ctx: *anyopaque,
rebuild: ?RebuildFn,
refresh: ?RefreshFn,
/// A terminal callback (done, error or shutdown) has been delivered.
finished: bool = false,
released: bool = false,

/// Initializes `self` and returns `req` with every caller callback routed
/// through it. `self` must stay valid until the request's arena is released.
pub fn wrap(self: *RealmGuard, req: Request) Request {
    self.* = .{
        .realm = req.params.realm,
        .owner = req.owner_ctx,
        .attribution = req.params.attribution_frame,
        .frame_id = req.params.frame_id,
        .resource_type = req.params.resource_type,
        .protect_from_abort = req.params.protect_from_abort,
        .keepalive = req.params.keepalive,
        .forward = Forward.fromRequest(req),
        .redirect_ctx = req.params.redirect_refresh_ctx orelse req.ctx,
        .rebuild = req.params.redirect_header_rebuild,
        .refresh = req.params.redirect_policy_refresh,
    };

    var wrapped = req;
    wrapped.ctx = self;
    wrapped.start_callback = if (req.start_callback != null) startCallback else null;
    wrapped.header_callback = headerCallback;
    wrapped.data_callback = dataCallback;
    wrapped.done_callback = doneCallback;
    wrapped.error_callback = errorCallback;
    wrapped.shutdown_callback = if (req.shutdown_callback != null) shutdownCallback else null;
    wrapped.params.redirect_refresh_ctx = self;
    wrapped.params.redirect_header_rebuild = if (self.rebuild != null) rebuildHeaders else null;
    wrapped.params.redirect_policy_refresh = if (self.refresh != null) refreshPolicy else null;
    wrapped.params.realm_guard = self;
    return wrapped;
}

/// Must run while the realm is still alive. The shutdown callback may release
/// the request, and with it `self`, so nothing is read after forwarding.
pub fn release(self: *RealmGuard) void {
    if (self.released) return;
    self.released = true;
    if (self.finished) return;
    self.finished = true;
    self.forward.forwardShutdown();
}

fn cast(ptr: *anyopaque) *RealmGuard {
    return @ptrCast(@alignCast(ptr));
}

fn startCallback(response: Response) anyerror!void {
    const self = cast(response.ctx);
    if (self.released) return;
    return self.forward.forwardStart(response);
}

fn headerCallback(response: Response) anyerror!bool {
    const self = cast(response.ctx);
    // Nobody is left to consume the body; only keepalive needs the exchange.
    if (self.released) return self.keepalive;
    return self.forward.forwardHeader(response);
}

fn dataCallback(response: Response, chunk: []const u8) anyerror!void {
    const self = cast(response.ctx);
    if (self.released) return;
    return self.forward.forwardData(response, chunk);
}

fn doneCallback(ctx: *anyopaque) anyerror!void {
    const self = cast(ctx);
    if (self.released) return;
    self.finished = true;
    return self.forward.forwardDone();
}

fn errorCallback(ctx: *anyopaque, err: anyerror) void {
    const self = cast(ctx);
    if (self.released) return;
    self.finished = true;
    self.forward.forwardErr(err);
}

fn shutdownCallback(ctx: *anyopaque) void {
    const self = cast(ctx);
    if (self.released or self.finished) return;
    self.finished = true;
    self.forward.forwardShutdown();
}

fn rebuildHeaders(ctx: *anyopaque, transfer: *Transfer, conn: *http.Connection) anyerror!void {
    const self = cast(ctx);
    // The rebuild state lives in the realm; keep the headers already owned.
    if (self.released) return;
    return self.rebuild.?(self.redirect_ctx, transfer, conn);
}

fn refreshPolicy(ctx: *anyopaque, transfer: *Transfer, prior_url: [:0]const u8) anyerror!void {
    const self = cast(ctx);
    if (self.released) return;
    return self.refresh.?(self.redirect_ctx, transfer, prior_url);
}

const Recorder = struct {
    done: u32 = 0,
    errors: u32 = 0,
    shutdowns: u32 = 0,

    fn header(_: Response) anyerror!bool {
        return true;
    }
    fn data(_: Response, _: []const u8) anyerror!void {}
    fn onDone(ctx: *anyopaque) anyerror!void {
        @as(*Recorder, @ptrCast(@alignCast(ctx))).done += 1;
    }
    fn onError(ctx: *anyopaque, _: anyerror) void {
        @as(*Recorder, @ptrCast(@alignCast(ctx))).errors += 1;
    }
    fn onShutdown(ctx: *anyopaque) void {
        @as(*Recorder, @ptrCast(@alignCast(ctx))).shutdowns += 1;
    }

    fn request(self: *Recorder) Request {
        return .{
            .ctx = self,
            // The guard only reads the redirect and keepalive fields.
            .params = blk: {
                var params: HttpClient.RequestParams = undefined;
                params.keepalive = false;
                params.realm = null;
                params.attribution_frame = null;
                params.frame_id = 0;
                params.resource_type = .fetch;
                params.protect_from_abort = false;
                params.redirect_refresh_ctx = null;
                params.redirect_header_rebuild = null;
                params.redirect_policy_refresh = null;
                break :blk params;
            },
            .header_callback = header,
            .data_callback = data,
            .done_callback = onDone,
            .error_callback = onError,
            .shutdown_callback = onShutdown,
        };
    }
};

test "RealmGuard: release delivers one shutdown and drops later callbacks" {
    var recorder: Recorder = .{};
    var guard: RealmGuard = undefined;
    const req = guard.wrap(recorder.request());

    guard.release();
    guard.release();
    try req.done_callback(req.ctx);
    req.error_callback(req.ctx, error.Abort);
    req.shutdown_callback.?(req.ctx);

    try std.testing.expectEqual(1, recorder.shutdowns);
    try std.testing.expectEqual(0, recorder.done);
    try std.testing.expectEqual(0, recorder.errors);
}

test "RealmGuard: a finished request is not shut down again" {
    var recorder: Recorder = .{};
    var guard: RealmGuard = undefined;
    const req = guard.wrap(recorder.request());

    try req.done_callback(req.ctx);
    guard.release();

    try std.testing.expectEqual(1, recorder.done);
    try std.testing.expectEqual(0, recorder.shutdowns);
}
