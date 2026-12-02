//! Host-visible manual verification lifecycle. This is a diagnostic state
//! machine, not a solver, browser controller or navigation retry mechanism.
const std = @import("std");
const Engine = @import("Engine.zig");

pub const State = enum {
    idle,
    observing,
    available,
    verification_required,
    awaiting_manual,
    manual_ended,
    denied,
    rate_limited,
    timed_out,
    cancelled,
};

pub const Identity = struct {
    frameId: u32,
    loaderId: u32,
    epoch: u64,

    pub fn eql(a: Identity, b: Identity) bool {
        return a.frameId == b.frameId and a.loaderId == b.loaderId and a.epoch == b.epoch;
    }
};

pub const Manual = struct {
    deadline: u64,
    outcome: enum { pending, ended, cancelled } = .pending,
};

pub const Snapshot = struct {
    identity: Identity,
    state: State,
    remainingMs: ?u64,
    verificationConfirmed: bool = false,
    automaticRetry: bool = false,
};

pub const Lifecycle = struct {
    owner: ?Identity = null,
    manual: ?Manual = null,

    pub fn reset(self: *Lifecycle) void {
        self.* = .{};
    }

    pub fn snapshot(self: *const Lifecycle, id: Identity, report: Engine.Report, now: u64, active: bool) Snapshot {
        var result: Snapshot = .{
            .identity = id,
            .state = .idle,
            .remainingMs = null,
        };
        if (!active) {
            result.state = .cancelled;
            return result;
        }
        // A response denial is never overridden by host acknowledgement.
        result.state = switch (report.status) {
            .unobserved => .observing,
            .not_detected, .provider_present => if (report.documentLoaded) .available else .observing,
            .verification_likely => .verification_required,
            .access_denied => .denied,
            .rate_limited => .rate_limited,
        };
        if (self.owner) |owner| {
            if (!owner.eql(id)) return result;
        } else return result;
        if (result.state != .verification_required) return result;
        if (self.manual) |manual| {
            result.state = switch (manual.outcome) {
                .ended => .manual_ended,
                .cancelled => .cancelled,
                .pending => if (now >= manual.deadline) .timed_out else .awaiting_manual,
            };
            if (result.state == .awaiting_manual) result.remainingMs = manual.deadline - now;
        }
        return result;
    }

    pub fn begin(self: *Lifecycle, id: Identity, expected: Identity, report: Engine.Report, now: u64, timeout_ms: u32, active: bool) !Snapshot {
        if (!id.eql(expected)) return error.StaleDocument;
        if (timeout_ms == 0 or timeout_ms > 300_000) return error.InvalidTimeout;
        const current = self.snapshot(id, report, now, active);
        // Only a reported verification request is eligible. No handoff for
        // ordinary widgets, explicit denials or rate-limited responses.
        if (current.state != .verification_required) return error.InvalidChallengeState;
        self.owner = id;
        self.manual = .{ .deadline = now +| @as(u64, timeout_ms) };
        return self.snapshot(id, report, now, active);
    }

    pub fn end(self: *Lifecycle, id: Identity, expected: Identity, report: Engine.Report, now: u64, active: bool, cancel: bool) !Snapshot {
        if (!id.eql(expected)) return error.StaleDocument;
        if (self.snapshot(id, report, now, active).state != .awaiting_manual) return error.InvalidChallengeState;
        self.manual.?.outcome = if (cancel) .cancelled else .ended;
        return self.snapshot(id, report, now, active);
    }
};

const test_identity: Identity = .{ .frameId = 1, .loaderId = 2, .epoch = 3 };

test "manual handoff expires and does not confirm access" {
    var lifecycle: Lifecycle = .{};
    const report = Engine.classify(.{ .document_interstitial = true, .navigation_started = true });
    const started = try lifecycle.begin(test_identity, test_identity, report, 100, 50, true);
    try std.testing.expectEqual(State.awaiting_manual, started.state);
    try std.testing.expectEqual(@as(?u64, 50), started.remainingMs);
    try std.testing.expectEqual(State.timed_out, lifecycle.snapshot(test_identity, report, 150, true).state);
    try std.testing.expectError(error.InvalidChallengeState, lifecycle.end(test_identity, test_identity, report, 150, true, false));
}

test "manual acknowledgement is not verification and never overrides denial" {
    var lifecycle: Lifecycle = .{};
    const report = Engine.classify(.{ .document_interstitial = true });
    _ = try lifecycle.begin(test_identity, test_identity, report, 100, 50, true);
    const ended = try lifecycle.end(test_identity, test_identity, report, 110, true, false);
    try std.testing.expectEqual(State.manual_ended, ended.state);
    try std.testing.expect(!ended.verificationConfirmed);
    const denied = Engine.classify(.{ .document_status = 429 });
    try std.testing.expectEqual(State.rate_limited, lifecycle.snapshot(test_identity, denied, 111, true).state);
}

test "stale documents and cancellation cannot reactivate handoff" {
    var lifecycle: Lifecycle = .{};
    const report = Engine.classify(.{ .document_interstitial = true });
    _ = try lifecycle.begin(test_identity, test_identity, report, 10, 100, true);
    const next: Identity = .{ .frameId = 1, .loaderId = 4, .epoch = 4 };
    try std.testing.expectError(error.StaleDocument, lifecycle.end(next, test_identity, report, 20, true, false));
    try std.testing.expectEqual(State.verification_required, lifecycle.snapshot(next, report, 20, true).state);
    try std.testing.expectEqual(State.cancelled, (try lifecycle.end(test_identity, test_identity, report, 20, true, true)).state);
    try std.testing.expectEqual(State.cancelled, lifecycle.snapshot(test_identity, report, 20, false).state);
}

test "denied documents and provider-only reports cannot begin handoff" {
    var lifecycle: Lifecycle = .{};
    try std.testing.expectError(error.InvalidChallengeState, lifecycle.begin(test_identity, test_identity, Engine.classify(.{ .document_status = 403 }), 1, 100, true));
    try std.testing.expectError(error.InvalidChallengeState, lifecycle.begin(test_identity, test_identity, Engine.classify(.{ .document_status = 429 }), 1, 100, true));
    try std.testing.expectError(error.InvalidChallengeState, lifecycle.begin(test_identity, test_identity, Engine.classify(.{ .document_loaded = true, .navigation_started = true }), 1, 100, true));
}
