//! Compatibility exports; implementation lives in src/core/platform/RealmState.zig.
const Impl = @import("../platform/RealmState.zig");

pub const State = Impl.State;
pub const Epoch = Impl.Epoch;
pub const RealmId = Impl.RealmId;
pub const DocumentId = Impl.DocumentId;
pub const TaskOwner = Impl.TaskOwner;
pub const taskOwnerIsStale = Impl.taskOwnerIsStale;
pub const allowsJsEntry = Impl.allowsJsEntry;
pub const owner = Impl.owner;
pub const beginTeardown = Impl.beginTeardown;
pub const canPublish = Impl.canPublish;
