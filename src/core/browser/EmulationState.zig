//! Compatibility exports; implementation lives in src/core/platform/EmulationState.zig.
const Impl = @import("../platform/EmulationState.zig");

pub const DeviceMetrics = Impl.DeviceMetrics;
pub const Geolocation = Impl.Geolocation;
pub const State = Impl.State;
