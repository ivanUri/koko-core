//! Bounds how long JavaScript run for a protocol client may keep the thread.
//!
//! A CDP or MCP worker answers its client on the thread that runs the page, so
//! a script that never returns would silence the session for good. The limit is
//! on the time between two host turns, not on an operation as a whole: waiting
//! for a promise, a timer or the network pets the watchdog and is not bounded
//! here.

const std = @import("std");
const js = @import("../js/js.zig");
const log = @import("../../support/log.zig");
const sync = @import("../../support/sync.zig");
const runtime_io = @import("../../support/io.zig");
const datetime = @import("../../support/datetime.zig");

const StallWatchdog = @This();

pub const default_limit_ms: u32 = 30_000;
const poll_ms = 50;

thread: ?std.Thread = null,
stop: std.Io.Event = .unset,
env: *js.Env = undefined,

mutex: sync.Mutex = .{},
// Guarded by `mutex`. A limit of zero means nothing is being watched.
limit_ms: u64 = 0,
deadline_ms: u64 = 0,
fired_count: u32 = 0,
needs_recovery: bool = false,

pub const Guard = struct {
    previous_limit_ms: u64,
    fired_count: u32,
};

/// Start watching with `limit_ms`, until `disarm`. Guards nest: the inner limit
/// applies while it is held.
pub fn arm(self: *StallWatchdog, env: *js.Env, limit_ms: u32) Guard {
    if (self.thread == null) {
        self.env = env;
        self.thread = std.Thread.spawn(.{}, run, .{self}) catch |err| blk: {
            log.warn(.js, "stall watchdog unavailable", .{ .err = err });
            break :blk null;
        };
    }

    self.mutex.lock();
    defer self.mutex.unlock();
    const guard = Guard{ .previous_limit_ms = self.limit_ms, .fired_count = self.fired_count };
    self.setLimit(limit_ms);
    return guard;
}

/// Returns whether a script was terminated while `guard` was held.
pub fn disarm(self: *StallWatchdog, guard: Guard) bool {
    self.mutex.lock();
    defer self.mutex.unlock();
    self.setLimit(guard.previous_limit_ms);
    return self.fired_count != guard.fired_count;
}

/// The host has the thread: restart the clock. Returns true once after a
/// termination, which the caller must then cancel.
pub fn pet(self: *StallWatchdog) bool {
    self.mutex.lock();
    defer self.mutex.unlock();
    self.setLimit(self.limit_ms);
    defer self.needs_recovery = false;
    return self.needs_recovery;
}

pub fn deinit(self: *StallWatchdog) void {
    const thread = self.thread orelse return;
    self.stop.set(runtime_io.get());
    thread.join();
    self.thread = null;
}

fn setLimit(self: *StallWatchdog, limit_ms: u64) void {
    self.limit_ms = limit_ms;
    self.deadline_ms = datetime.milliTimestamp(.monotonic) +| limit_ms;
}

fn run(self: *StallWatchdog) void {
    const io = runtime_io.get();
    while (!self.stop.isSet()) {
        self.stop.waitTimeout(io, .{ .duration = .{
            .raw = .fromMilliseconds(poll_ms),
            .clock = .awake,
        } }) catch {};
        if (self.stop.isSet()) return;

        // Terminate under the lock, so a disarmed guard is never hit late.
        self.mutex.lock();
        defer self.mutex.unlock();
        if (self.limit_ms == 0 or datetime.milliTimestamp(.monotonic) < self.deadline_ms) continue;
        log.warn(.js, "script stall terminate", .{ .limit_ms = self.limit_ms });
        self.fired_count +%= 1;
        self.needs_recovery = true;
        self.setLimit(self.limit_ms);
        self.env.interruptScript();
    }
}
