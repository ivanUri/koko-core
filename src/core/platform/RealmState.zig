//! Pure realm ownership and entry policy. No Frame, V8 or runtime dependency.
const std = @import("std");

pub const State = enum {
    /// Realm objects are being allocated and wired. No external observer may
    /// observe WindowProxy/execution context/injected scripts in this phase.
    initializing,
    /// JS, timers, and DOM mutations for this realm are allowed.
    active,
    /// Teardown: no new scheduled macrotasks (see `Timers.schedule`); in-flight
    /// work should finish or self-drop via epoch checks.
    draining,
    /// Realm V8 context disposed or disposing; must not schedule new work.
    dead,
};

pub const Epoch = u64;

pub const RealmId = u32;
pub const DocumentId = u32;

/// Captured ownership for async work (timers, microtasks, fetch, MO, CE).
pub const TaskOwner = struct {
    realm_id: RealmId,
    epoch: Epoch,
    /// When non-null, must match current loader/document attribution.
    document_id: ?DocumentId = null,
};

pub fn taskOwnerIsStale(scheduled: TaskOwner, current: TaskOwner) bool {
    if (scheduled.realm_id != current.realm_id) return true;
    if (scheduled.epoch != current.epoch) return true;
    if (scheduled.document_id) |sd| {
        if (current.document_id) |cd| {
            if (sd != cd) return true;
        } else return true;
    }
    return false;
}

/// Strict entry for a live realm; draining entry is reserved for the
/// existing internal checkpoint policy, never for external embedder calls.
pub fn allowsJsEntry(state: State, allow_draining: bool, initializing_allowed: bool) bool {
    if (!allow_draining) return state == .active;
    return switch (state) {
        .active, .draining => true,
        .initializing => initializing_allowed,
        .dead => false,
    };
}

/// Teardown leaves every live state, including a realm that was never
/// published; a dead realm stays dead.
pub fn beginTeardown(state: State) State {
    return switch (state) {
        .initializing, .active, .draining => .draining,
        .dead => .dead,
    };
}

/// Publication is for a realm still being built. Teardown is one-way: a late
/// parse completion must not revive a departing realm.
pub fn canPublish(state: State) bool {
    return state == .initializing or state == .active;
}

test "teardown is one-way from every state" {
    try std.testing.expectEqual(State.draining, beginTeardown(.initializing));
    try std.testing.expectEqual(State.draining, beginTeardown(.active));
    try std.testing.expectEqual(State.dead, beginTeardown(.dead));
    try std.testing.expect(!canPublish(beginTeardown(.initializing)));
    try std.testing.expect(canPublish(.initializing));
}

pub fn owner(realm_id: RealmId, epoch: Epoch, document_id: DocumentId) TaskOwner {
    return .{ .realm_id = realm_id, .epoch = epoch, .document_id = document_id };
}

test "realm ownership and JS entry policy" {
    for ([_]State{ .initializing, .active, .draining, .dead }) |state| {
        try std.testing.expectEqual(state == .active, allowsJsEntry(state, false, true));
        try std.testing.expectEqual(state != .dead, allowsJsEntry(state, true, true));
        try std.testing.expectEqual(state == .active or state == .draining, allowsJsEntry(state, true, false));
    }
    const a = owner(7, 3, 10);
    try std.testing.expect(!taskOwnerIsStale(a, a));
    try std.testing.expect(taskOwnerIsStale(a, owner(7, 4, 10)));
    try std.testing.expect(taskOwnerIsStale(a, owner(7, 3, 11)));
    try std.testing.expect(taskOwnerIsStale(a, owner(8, 3, 10)));
    try std.testing.expect(!taskOwnerIsStale(.{ .realm_id = 7, .epoch = 3 }, a));
}
