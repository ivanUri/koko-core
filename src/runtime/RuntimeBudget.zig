// Host scheduling defaults. These are fairness limits, not Web API semantics.
// Keep the limits explicit and shared; the caller's deadline remains authoritative.
pub const browser_turn_ms: u32 = 10;
pub const browser_turn_slices: u8 = 64;
pub const platform_turns: u8 = 64;
pub const checkpoint_passes: u32 = 512;
pub const background_drain_ms: u32 = 2000;
pub const network_poll_ms: u32 = 200;
pub const observation_poll_ms: u32 = 50;
pub const deferred_parse_slices: u8 = 48;
pub const interleaved_tasks: u32 = 48;
pub const http_scheduler_slices: u8 = 48;
pub const priority_burst: u8 = 8;
pub const queue_drain: u32 = 64;
