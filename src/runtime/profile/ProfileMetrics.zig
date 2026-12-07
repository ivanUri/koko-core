const std = @import("std");

/// These counters measure optional profile adapter lookups, not Web API
/// completeness or the implementation that ultimately handles a miss.
pub const Surface = enum { canvas, audio, webgl, text };
pub const Outcome = enum { hit, miss, bypassed };

pub const Counts = struct {
    hits: u64 = 0,
    misses: u64 = 0,
    bypassed: u64 = 0,

    pub fn hitRate(self: Counts) ?f64 {
        const attempts = self.hits + self.misses;
        if (attempts == 0) return null;
        return @as(f64, @floatFromInt(self.hits)) / @as(f64, @floatFromInt(attempts));
    }
};

pub const Snapshot = struct {
    canvas: Counts,
    audio: Counts,
    webgl: Counts,
    text: Counts,

    pub fn total(self: Snapshot) Counts {
        var result: Counts = .{};
        for ([_]Counts{ self.canvas, self.audio, self.webgl, self.text }) |count| {
            result.hits += count.hits;
            result.misses += count.misses;
            result.bypassed += count.bypassed;
        }
        return result;
    }

    pub fn hitRate(self: Snapshot) ?f64 {
        return self.total().hitRate();
    }
};

const Counter = struct {
    hits: std.atomic.Value(u64) = .init(0),
    misses: std.atomic.Value(u64) = .init(0),
    bypassed: std.atomic.Value(u64) = .init(0),

    fn record(self: *Counter, outcome: Outcome) void {
        const target = switch (outcome) {
            .hit => &self.hits,
            .miss => &self.misses,
            .bypassed => &self.bypassed,
        };
        _ = target.fetchAdd(1, .monotonic);
    }

    fn snapshot(self: *const Counter) Counts {
        return .{
            .hits = self.hits.load(.monotonic),
            .misses = self.misses.load(.monotonic),
            .bypassed = self.bypassed.load(.monotonic),
        };
    }
};

pub const Counters = struct {
    surfaces: [4]Counter = [_]Counter{.{}} ** 4,

    pub fn record(self: *Counters, surface: Surface, outcome: Outcome) void {
        self.surfaces[@intFromEnum(surface)].record(outcome);
    }

    pub fn snapshot(self: *const Counters) Snapshot {
        return .{
            .canvas = self.surfaces[@intFromEnum(Surface.canvas)].snapshot(),
            .audio = self.surfaces[@intFromEnum(Surface.audio)].snapshot(),
            .webgl = self.surfaces[@intFromEnum(Surface.webgl)].snapshot(),
            .text = self.surfaces[@intFromEnum(Surface.text)].snapshot(),
        };
    }
};

var process: Counters = .{};

pub fn record(session: *Counters, surface: Surface, outcome: Outcome) void {
    session.record(surface, outcome);
    process.record(surface, outcome);
}

pub fn snapshot() Snapshot {
    return process.snapshot();
}

test "profile metrics: sessions remain independent and bypasses are not misses" {
    var first: Counters = .{};
    var second: Counters = .{};
    try std.testing.expect(first.snapshot().hitRate() == null);
    first.record(.canvas, .hit);
    first.record(.canvas, .miss);
    first.record(.audio, .bypassed);
    second.record(.webgl, .miss);
    try std.testing.expectEqual(@as(u64, 1), first.snapshot().total().bypassed);
    try std.testing.expectApproxEqAbs(@as(f64, 0.5), first.snapshot().hitRate().?, 0.0001);
    try std.testing.expectEqual(@as(u64, 0), second.snapshot().total().hits);
    try std.testing.expectEqual(@as(f64, 0), second.snapshot().hitRate().?);
}
