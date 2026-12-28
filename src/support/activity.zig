//! Diagnostics for "the page is still running but nothing is logged".
//!
//! The thread that owns the isolate records what it is doing (script, task,
//! microtask checkpoint, event listener, custom element reaction) and which
//! DOM binding it is in. A monitor thread reports that state periodically, so
//! a stall is visible even when the owner thread never returns.
//!
//! Recording is off unless the owner thread started a `Monitor`; every call is
//! then a single thread-local check elsewhere.

const std = @import("std");
const log = @import("log.zig");
const sync = @import("sync.zig");
const datetime = @import("datetime.zig");

pub const Kind = enum {
    script,
    module,
    task,
    microtasks,
    event_listener,
    custom_element,
};

/// Activities at least this long are logged when they finish.
const slow_activity_ms = 100;
const report_interval_ms = 2000;
const max_depth = 16;
const max_label = 180;
const top_count = 8;

/// One per binding instantiation. Lives for the whole process.
pub const ApiStat = struct {
    name: []const u8,
    calls: std.atomic.Value(u64) = .init(0),
    linked: std.atomic.Value(bool) = .init(false),
    next: ?*ApiStat = null,
    /// Call count at the previous report. Monitor thread only.
    reported: u64 = 0,
};

const Entry = struct {
    kind: Kind,
    label_len: u8,
    label_buf: [max_label]u8,
    started_ms: u64,
    calls_at_start: u64,

    fn label(self: *const Entry) []const u8 {
        return self.label_buf[0..self.label_len];
    }
};

threadlocal var tracing = false;

var mutex: sync.Mutex = .{};
var stack: [max_depth]Entry = undefined;
var depth: usize = 0;

var stats_head: std.atomic.Value(?*ApiStat) = .init(null);
var total_calls: std.atomic.Value(u64) = .init(0);
var current_api: std.atomic.Value(?*ApiStat) = .init(null);
/// Changes on every binding entry and exit. Unchanged between two reports
/// while an API is current means the thread is stuck inside that one call.
var api_sequence: std.atomic.Value(u64) = .init(0);
var stack_requested: std.atomic.Value(bool) = .init(false);

fn now() u64 {
    return datetime.milliTimestamp(.monotonic);
}

pub const Scope = struct {
    active: bool,

    pub fn leave(self: Scope) void {
        if (!self.active) return;
        var finished: Entry = undefined;
        {
            mutex.lock();
            defer mutex.unlock();
            if (depth == 0) return;
            depth -= 1;
            if (depth >= max_depth) return;
            finished = stack[depth];
        }
        const elapsed = now() -| finished.started_ms;
        if (elapsed < slow_activity_ms) return;
        log.info(.app, "slow activity", .{
            .kind = finished.kind,
            .label = finished.label(),
            .ms = elapsed,
            .api_calls = total_calls.load(.monotonic) -| finished.calls_at_start,
        });
    }
};

/// The label is copied, so it may be freed as soon as this returns.
pub fn enter(kind: Kind, label: []const u8) Scope {
    if (!tracing) return .{ .active = false };
    mutex.lock();
    defer mutex.unlock();
    // Deeper nesting is counted but not recorded.
    if (depth < max_depth) {
        const entry = &stack[depth];
        const len = @min(label.len, max_label);
        entry.kind = kind;
        entry.label_len = @intCast(len);
        // Keep the tail: script URLs differ at the end.
        @memcpy(entry.label_buf[0..len], label[label.len - len ..]);
        entry.started_ms = now();
        entry.calls_at_start = total_calls.load(.monotonic);
    }
    depth += 1;
    return .{ .active = true };
}

pub const ApiScope = struct {
    active: bool,
    previous: ?*ApiStat,

    pub fn leave(self: ApiScope) void {
        if (!self.active) return;
        current_api.store(self.previous, .monotonic);
        _ = api_sequence.fetchAdd(1, .monotonic);
    }
};

pub fn enterApi(stat: *ApiStat) ApiScope {
    if (!tracing) return .{ .active = false, .previous = null };
    if (!stat.linked.load(.monotonic) and !stat.linked.swap(true, .acq_rel)) {
        var head = stats_head.load(.monotonic);
        while (true) {
            stat.next = head;
            head = stats_head.cmpxchgWeak(head, stat, .release, .monotonic) orelse break;
        }
    }
    _ = stat.calls.fetchAdd(1, .monotonic);
    _ = total_calls.fetchAdd(1, .monotonic);
    _ = api_sequence.fetchAdd(1, .monotonic);
    return .{ .active = true, .previous = current_api.swap(stat, .monotonic) };
}

/// True once after the monitor asked for a JS stack. The owner thread should
/// then log it: only that thread may inspect the isolate.
pub fn takeStackRequest() bool {
    if (!tracing) return false;
    if (!stack_requested.load(.monotonic)) return false;
    return stack_requested.swap(false, .acq_rel);
}

pub const Monitor = struct {
    stop_event: std.Io.Event = .unset,
    thread: ?std.Thread = null,
    started_ms: u64 = 0,
    /// Monitor thread only.
    last_calls: u64 = 0,
    last_sequence: u64 = 0,

    /// Call on the thread that runs JavaScript; `stop` on the same thread.
    pub fn start(self: *Monitor) void {
        tracing = true;
        self.started_ms = now();
        self.thread = std.Thread.spawn(.{}, run, .{self}) catch |err| {
            log.warn(.app, "activity monitor unavailable", .{ .err = err });
            return;
        };
    }

    pub fn stop(self: *Monitor) void {
        if (self.thread) |thread| {
            self.stop_event.set(@import("io.zig").get());
            thread.join();
            self.thread = null;
        }
        logTop("api totals", false);
        log.info(.app, "activity summary", .{
            .elapsed_ms = now() -| self.started_ms,
            .api_calls = total_calls.load(.monotonic),
        });
        tracing = false;
    }

    fn run(self: *Monitor) void {
        const io = @import("io.zig").get();
        while (!self.stop_event.isSet()) {
            self.stop_event.waitTimeout(io, .{ .duration = .{
                .raw = .fromMilliseconds(report_interval_ms),
                .clock = .awake,
            } }) catch {};
            if (self.stop_event.isSet()) return;
            self.report();
        }
    }

    fn report(self: *Monitor) void {
        var snapshot: [max_depth]Entry = undefined;
        const recorded = blk: {
            mutex.lock();
            defer mutex.unlock();
            const count = @min(depth, max_depth);
            @memcpy(snapshot[0..count], stack[0..count]);
            break :blk count;
        };

        const at = now();
        const calls = total_calls.load(.monotonic);
        const sequence = api_sequence.load(.monotonic);
        const api = current_api.load(.monotonic);
        const delta = calls -| self.last_calls;
        const stuck_in_api = api != null and sequence == self.last_sequence;
        self.last_calls = calls;
        self.last_sequence = sequence;

        log.warn(.app, "activity heartbeat", .{
            .elapsed_ms = at -| self.started_ms,
            .depth = recorded,
            .api_calls_since_last = delta,
            .api_calls_total = calls,
            .in_api = if (api) |stat| stat.name else "none",
            .stuck_in_api = stuck_in_api,
            // A request the owner thread never served: it has made no binding
            // call for a whole interval (pure JS loop, native loop or idle).
            .stack_unserved = stack_requested.load(.monotonic),
        });
        for (snapshot[0..recorded], 0..) |*entry, level| {
            log.warn(.app, "activity frame", .{
                .level = level,
                .kind = entry.kind,
                .label = entry.label(),
                .running_ms = at -| entry.started_ms,
                .api_calls = calls -| entry.calls_at_start,
            });
        }
        if (delta > 0) logTop("api busiest", true);
        stack_requested.store(true, .release);
    }
};

/// Logs the most called bindings, either since the previous report or overall.
fn logTop(comptime title: []const u8, since_last: bool) void {
    var best: [top_count]?*ApiStat = @splat(null);
    var best_calls: [top_count]u64 = @splat(0);

    var node = stats_head.load(.acquire);
    while (node) |stat| : (node = stat.next) {
        const calls = stat.calls.load(.monotonic);
        const count = if (since_last) calls -| stat.reported else calls;
        if (since_last) stat.reported = calls;
        var index: usize = 0;
        while (index < top_count and count <= best_calls[index]) index += 1;
        if (index == top_count) continue;
        var shift: usize = top_count - 1;
        while (shift > index) : (shift -= 1) {
            best[shift] = best[shift - 1];
            best_calls[shift] = best_calls[shift - 1];
        }
        best[index] = stat;
        best_calls[index] = count;
    }

    for (best, best_calls, 0..) |maybe, count, rank| {
        const stat = maybe orelse return;
        log.info(.app, title, .{ .rank = rank + 1, .calls = count, .api = stat.name });
    }
}

test "activity: nesting and api scopes are inert until tracing" {
    var stat: ApiStat = .{ .name = "test" };
    const scope = enter(.script, "a");
    const api = enterApi(&stat);
    try std.testing.expect(!scope.active);
    try std.testing.expect(!api.active);
    try std.testing.expect(!takeStackRequest());
    api.leave();
    scope.leave();
    try std.testing.expectEqual(@as(u64, 0), stat.calls.load(.monotonic));
}

test "activity: api scopes count calls and restore the outer call" {
    tracing = true;
    defer tracing = false;

    const Static = struct {
        var outer: ApiStat = .{ .name = "outer" };
        var inner: ApiStat = .{ .name = "inner" };
    };
    const first = enterApi(&Static.outer);
    const second = enterApi(&Static.inner);
    try std.testing.expectEqual(&Static.inner, current_api.load(.monotonic).?);
    second.leave();
    try std.testing.expectEqual(&Static.outer, current_api.load(.monotonic).?);
    first.leave();
    try std.testing.expect(current_api.load(.monotonic) == null);
    try std.testing.expectEqual(@as(u64, 1), Static.inner.calls.load(.monotonic));
}
