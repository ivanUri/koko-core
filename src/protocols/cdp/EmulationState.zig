//! Compatibility exports for CDP. The engine owns emulation state.
const Engine = @import("../../core/browser/EmulationState.zig");

pub const DeviceMetrics = Engine.DeviceMetrics;
pub const Geolocation = Engine.Geolocation;
pub const State = Engine.State;
