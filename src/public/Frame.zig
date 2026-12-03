//! Root browsing-context handle. Resolves the current Frame on every call,
//! because navigation may destroy and replace the underlying Frame.
//! Valid only while its host-owned Session remains alive and unchanged.
const std = @import("std");
const CoreFrame = @import("../core/browser/Frame.zig");
const CoreSession = @import("../core/browser/Session.zig");
const Runner = @import("../core/browser/Runner.zig");
const js = @import("../core/js/js.zig");
const dump = @import("../core/browser/dump.zig");

pub const Frame = struct {
    session: *CoreSession,
    frame_id: u32,

    pub const WaitOpts = Runner.WaitOpts;
    pub const WaitOutcome = Runner.WaitOutcome;

    fn resolve(self: Frame) !*CoreFrame {
        const page = self.session.currentPage() orelse return error.StalePage;
        if (page.frame.frameId() != self.frame_id) return error.StalePage;
        return &page.frame;
    }

    fn requireIdle(self: Frame) !void {
        if (self.session.activeIsEvaluating() or self.session.navigationCritical()) return error.EngineBusy;
    }

    fn live(self: Frame) !*CoreFrame {
        try self.requireIdle();
        const frame = try self.resolve();
        if (self.session.pendingPage() != null or !frame.realmReadyForExternalObservers() or frame.isGoingAway())
            return error.RealmNotReady;
        return frame;
    }

    /// Submit navigation; call wait separately and check its explicit outcome.
    pub fn goto(self: Frame, url: [:0]const u8) !void {
        try self.requireIdle();
        _ = try self.resolve();
        if (self.session.pendingPage() != null or !self.session.canDestructivelyTeardown(self.frame_id)) return error.EngineBusy;
        try self.session.initiateRootNavigation(self.frame_id, url, .{ .reason = .address_bar });
    }

    pub fn wait(self: Frame, opts: WaitOpts) !WaitOutcome {
        try self.requireIdle();
        _ = try self.resolve();
        if (self.session.cdp_frame_override != null) return error.EngineBusy;
        var runner = try self.session.runner(.{});
        return runner.waitWithOutcome(opts);
    }

    /// Serialize the live DOM to a caller-owned writer, without a CSSOM export
    /// snapshot. The caller controls allocation and output limits.
    pub fn content(self: Frame, writer: *std.Io.Writer) !void {
        const frame = try self.live();
        try dump.root(frame.document, .{ .shadow = .skip, .include_cssom_snapshot = false }, writer, frame);
    }

    /// Execute synchronous JS and copy its string conversion into the caller's
    /// allocator. The caller frees the result; no V8 handle escapes this call.
    /// This does not await Promises.
    pub fn evalString(self: Frame, allocator: std.mem.Allocator, code: []const u8) ![]const u8 {
        const frame = try self.live();
        try frame.js.execution.validateJsEntry(.strict_active, .unknown);
        var scope: js.Local.Scope = undefined;
        if (!frame.js.tryLocalScope(&scope)) return error.RealmNotReady;
        defer scope.deinit();
        var catch_scope: js.TryCatch = undefined;
        catch_scope.init(&scope.local);
        defer catch_scope.deinit();
        const value = try scope.local.exec(code, "koko.embedder");
        return value.toStringSliceWithAlloc(allocator);
    }

    pub fn close(self: Frame) !void {
        try self.requireIdle();
        _ = try self.resolve();
        if (self.session.pendingPage() != null or !self.session.canDestructivelyTeardown(self.frame_id)) return error.EngineBusy;
        self.session.removePage();
    }
};
