const std = @import("std");

pub const Source = enum {
    captured_profile,
    native,
    lightweight_fallback,
    unsupported,
};

pub const Snapshot = struct {
    canvas_captured: u64,
    canvas_native: u64,
    canvas_lightweight: u64,
    canvas_unsupported: u64,
    audio_captured: u64,
    audio_native: u64,
    audio_lightweight: u64,
    audio_unsupported: u64,
    webgl_captured: u64,
    webgl_native: u64,
    webgl_lightweight: u64,
    webgl_unsupported: u64,
    text_captured: u64,
    text_native: u64,
    text_lightweight: u64,
    text_unsupported: u64,

    pub fn total(self: Snapshot) u64 {
        return self.canvasTotal() + self.audioTotal() + self.webglTotal() + self.textTotal();
    }

    pub fn captured(self: Snapshot) u64 {
        return self.canvas_captured + self.audio_captured + self.webgl_captured + self.text_captured;
    }

    pub fn hitRate(self: Snapshot) f64 {
        const n = self.total();
        if (n == 0) return 0;
        return @as(f64, @floatFromInt(self.captured())) / @as(f64, @floatFromInt(n));
    }

    fn canvasTotal(self: Snapshot) u64 {
        return self.canvas_captured + self.canvas_native + self.canvas_lightweight + self.canvas_unsupported;
    }
    fn audioTotal(self: Snapshot) u64 {
        return self.audio_captured + self.audio_native + self.audio_lightweight + self.audio_unsupported;
    }
    fn webglTotal(self: Snapshot) u64 {
        return self.webgl_captured + self.webgl_native + self.webgl_lightweight + self.webgl_unsupported;
    }
    fn textTotal(self: Snapshot) u64 {
        return self.text_captured + self.text_native + self.text_lightweight + self.text_unsupported;
    }
};

const Counter = struct {
    captured: std.atomic.Value(u64) = .init(0),
    native: std.atomic.Value(u64) = .init(0),
    lightweight: std.atomic.Value(u64) = .init(0),
    unsupported: std.atomic.Value(u64) = .init(0),

    fn record(self: *Counter, source: Source) void {
        const target = switch (source) {
            .captured_profile => &self.captured,
            .native => &self.native,
            .lightweight_fallback => &self.lightweight,
            .unsupported => &self.unsupported,
        };
        _ = target.fetchAdd(1, .monotonic);
    }
};

var canvas: Counter = .{};
var audio: Counter = .{};
var webgl: Counter = .{};
var text: Counter = .{};

pub fn recordCanvas(source: Source) void {
    canvas.record(source);
}

pub fn recordAudio(source: Source) void {
    audio.record(source);
}

pub fn recordWebGL(source: Source) void {
    webgl.record(source);
}

pub fn recordText(source: Source) void {
    text.record(source);
}

pub fn snapshot() Snapshot {
    return .{
        .canvas_captured = canvas.captured.load(.monotonic),
        .canvas_native = canvas.native.load(.monotonic),
        .canvas_lightweight = canvas.lightweight.load(.monotonic),
        .canvas_unsupported = canvas.unsupported.load(.monotonic),
        .audio_captured = audio.captured.load(.monotonic),
        .audio_native = audio.native.load(.monotonic),
        .audio_lightweight = audio.lightweight.load(.monotonic),
        .audio_unsupported = audio.unsupported.load(.monotonic),
        .webgl_captured = webgl.captured.load(.monotonic),
        .webgl_native = webgl.native.load(.monotonic),
        .webgl_lightweight = webgl.lightweight.load(.monotonic),
        .webgl_unsupported = webgl.unsupported.load(.monotonic),
        .text_captured = text.captured.load(.monotonic),
        .text_native = text.native.load(.monotonic),
        .text_lightweight = text.lightweight.load(.monotonic),
        .text_unsupported = text.unsupported.load(.monotonic),
    };
}

test "ProfileMetrics: hit rate uses observed adapter lookups only" {
    var sample: Snapshot = .{
        .canvas_captured = 3,
        .canvas_native = 1,
        .canvas_lightweight = 0,
        .canvas_unsupported = 0,
        .audio_captured = 0,
        .audio_native = 2,
        .audio_lightweight = 0,
        .audio_unsupported = 0,
        .webgl_captured = 0,
        .webgl_native = 0,
        .webgl_lightweight = 1,
        .webgl_unsupported = 0,
        .text_captured = 0,
        .text_native = 0,
        .text_lightweight = 0,
        .text_unsupported = 1,
    };
    try std.testing.expectApproxEqAbs(@as(f64, 0.375), sample.hitRate(), 0.0001);
    sample.canvas_captured = 0;
    try std.testing.expect(sample.hitRate() < 0.375);
}
