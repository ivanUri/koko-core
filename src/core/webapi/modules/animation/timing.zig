//! Web Animations timing model: effect timing, easing and computed timing.
//! https://drafts.csswg.org/web-animations-1/#timing-model

const std = @import("std");

const whitespace = &std.ascii.whitespace;

pub const Fill = enum { auto, none, forwards, backwards, both };
pub const Direction = enum { normal, reverse, alternate, @"alternate-reverse" };

pub const Timing = struct {
    delay: f64 = 0,
    end_delay: f64 = 0,
    fill: Fill = .auto,
    iteration_start: f64 = 0,
    iterations: f64 = 1,
    /// Null is "auto".
    duration: ?f64 = null,
    direction: Direction = .normal,
    easing: []const u8 = "linear",

    pub fn iterationDuration(self: Timing) f64 {
        return self.duration orelse 0;
    }

    pub fn activeDuration(self: Timing) f64 {
        const duration = self.iterationDuration();
        if (duration == 0 or self.iterations == 0) return 0;
        return duration * self.iterations;
    }

    pub fn endTime(self: Timing) f64 {
        return @max(self.delay + self.activeDuration() + self.end_delay, 0);
    }

    pub fn fillsForwards(self: Timing) bool {
        return self.fill == .forwards or self.fill == .both;
    }

    fn fillsBackwards(self: Timing) bool {
        return self.fill == .backwards or self.fill == .both;
    }
};

pub const Computed = struct {
    /// Null when the effect is not in effect.
    progress: ?f64 = null,
    current_iteration: ?f64 = null,
};

pub fn compute(timing: Timing, local_time: ?f64, playback_rate: f64) Computed {
    const time = local_time orelse return .{};
    const active_duration = timing.activeDuration();
    const end = timing.endTime();
    const before_boundary = @max(@min(timing.delay, end), 0);
    const after_boundary = @max(@min(timing.delay + active_duration, end), 0);
    const backwards = playback_rate < 0;

    const Phase = enum { before, active, after };
    const phase: Phase = if (time < before_boundary or (backwards and time == before_boundary))
        .before
    else if (time > after_boundary or (!backwards and time == after_boundary))
        .after
    else
        .active;

    const active_time: f64 = switch (phase) {
        .before => if (timing.fillsBackwards()) @max(time - timing.delay, 0) else return .{},
        .active => time - timing.delay,
        .after => if (timing.fillsForwards()) @max(@min(time - timing.delay, active_duration), 0) else return .{},
    };

    const duration = timing.iterationDuration();
    const overall = (if (duration == 0)
        (if (phase == .before) 0 else timing.iterations)
    else
        active_time / duration) + timing.iteration_start;

    var simple = if (std.math.isInf(overall)) @mod(timing.iteration_start, 1) else @mod(overall, 1);
    if (simple == 0 and phase != .before and active_time == active_duration and timing.iterations != 0) {
        simple = 1;
    }

    const iteration = if (phase == .after and std.math.isInf(timing.iterations))
        timing.iterations
    else if (simple == 1)
        @floor(overall) - 1
    else
        @floor(overall);

    const forwards = switch (timing.direction) {
        .normal => true,
        .reverse => false,
        .alternate, .@"alternate-reverse" => blk: {
            const index = if (timing.direction == .alternate) iteration else iteration + 1;
            break :blk std.math.isInf(index) or @mod(index, 2) == 0;
        },
    };
    const directed = if (forwards) simple else 1 - simple;
    return .{ .progress = ease(timing.easing, directed), .current_iteration = iteration };
}

const Easing = union(enum) {
    linear,
    bezier: [4]f64,
    steps: struct { count: f64, position: StepPosition },
    points: []const u8,
};

const StepPosition = enum { start, end, none, both };

fn arguments(text: []const u8, prefix: []const u8) ?[]const u8 {
    if (!std.mem.startsWith(u8, text, prefix) or !std.mem.endsWith(u8, text, ")")) return null;
    return text[prefix.len .. text.len - 1];
}

fn number(text: []const u8) ?f64 {
    const value = std.fmt.parseFloat(f64, std.mem.trim(u8, text, whitespace)) catch return null;
    return if (std.math.isFinite(value)) value else null;
}

fn parse(raw: []const u8) ?Easing {
    const text = std.mem.trim(u8, raw, whitespace);
    const eql = std.mem.eql;
    if (eql(u8, text, "linear")) return .linear;
    if (eql(u8, text, "ease")) return .{ .bezier = .{ 0.25, 0.1, 0.25, 1 } };
    if (eql(u8, text, "ease-in")) return .{ .bezier = .{ 0.42, 0, 1, 1 } };
    if (eql(u8, text, "ease-out")) return .{ .bezier = .{ 0, 0, 0.58, 1 } };
    if (eql(u8, text, "ease-in-out")) return .{ .bezier = .{ 0.42, 0, 0.58, 1 } };
    if (eql(u8, text, "step-start")) return .{ .steps = .{ .count = 1, .position = .start } };
    if (eql(u8, text, "step-end")) return .{ .steps = .{ .count = 1, .position = .end } };

    if (arguments(text, "cubic-bezier(")) |inner| {
        var it = std.mem.splitScalar(u8, inner, ',');
        var points: [4]f64 = undefined;
        for (&points) |*point| point.* = number(it.next() orelse return null) orelse return null;
        if (it.next() != null or points[0] < 0 or points[0] > 1 or points[2] < 0 or points[2] > 1) return null;
        return .{ .bezier = points };
    }
    if (arguments(text, "steps(")) |inner| {
        var it = std.mem.splitScalar(u8, inner, ',');
        const count = number(it.next().?) orelse return null;
        if (count < 1 or count != @floor(count)) return null;
        var position: StepPosition = .end;
        if (it.next()) |word| {
            const name = std.mem.trim(u8, word, whitespace);
            position = if (eql(u8, name, "start") or eql(u8, name, "jump-start"))
                .start
            else if (eql(u8, name, "end") or eql(u8, name, "jump-end"))
                .end
            else if (eql(u8, name, "jump-none"))
                .none
            else if (eql(u8, name, "jump-both"))
                .both
            else
                return null;
        }
        if (it.next() != null or (position == .none and count < 2)) return null;
        return .{ .steps = .{ .count = count, .position = position } };
    }
    if (arguments(text, "linear(")) |inner| {
        var it = std.mem.splitScalar(u8, inner, ',');
        var stops: usize = 0;
        while (it.next()) |stop| : (stops += 1) {
            var words = std.mem.tokenizeAny(u8, stop, whitespace);
            _ = number(words.next() orelse return null) orelse return null;
        }
        return if (stops < 2) null else .{ .points = inner };
    }
    return null;
}

pub fn isValidEasing(text: []const u8) bool {
    return parse(text) != null;
}

pub fn ease(text: []const u8, input: f64) f64 {
    switch (parse(text) orelse return input) {
        .linear => return input,
        .bezier => |p| return bezier(p, input),
        .steps => |s| {
            var step = @floor(input * s.count);
            if (s.position == .start or s.position == .both) step += 1;
            const jumps = switch (s.position) {
                .start, .end => s.count,
                .none => s.count - 1,
                .both => s.count + 1,
            };
            if (input >= 0 and step < 0) step = 0;
            if (input <= 1 and step > jumps) step = jumps;
            return step / jumps;
        },
        .points => |inner| return piecewise(inner, input),
    }
}

fn sample(a: f64, b: f64, t: f64) f64 {
    const u = 1 - t;
    return 3 * u * u * t * a + 3 * u * t * t * b + t * t * t;
}

fn bezier(p: [4]f64, x: f64) f64 {
    if (x <= 0) return 0;
    if (x >= 1) return 1;
    // x(t) is monotonic because both control x values are within [0, 1].
    var low: f64 = 0;
    var high: f64 = 1;
    for (0..40) |_| {
        const middle = (low + high) / 2;
        if (sample(p[0], p[2], middle) < x) low = middle else high = middle;
    }
    return sample(p[1], p[3], (low + high) / 2);
}

/// `linear(0, 0.25 40%, 1)`: stops without a position are spread evenly
/// between their positioned neighbours.
fn piecewise(inner: []const u8, x: f64) f64 {
    var outputs: [64]f64 = undefined;
    var inputs: [64]?f64 = undefined;
    var count: usize = 0;
    var it = std.mem.splitScalar(u8, inner, ',');
    while (it.next()) |stop| {
        if (count == outputs.len) break;
        var words = std.mem.tokenizeAny(u8, stop, whitespace);
        outputs[count] = number(words.next() orelse return x) orelse return x;
        inputs[count] = if (words.next()) |at| (number(std.mem.trimEnd(u8, at, "%")) orelse return x) / 100 else null;
        count += 1;
    }
    if (count < 2) return x;
    if (inputs[0] == null) inputs[0] = 0;
    if (inputs[count - 1] == null) inputs[count - 1] = 1;
    var previous: usize = 0;
    for (1..count) |i| {
        const at = inputs[i] orelse continue;
        const from = inputs[previous].?;
        const gap: f64 = @floatFromInt(i - previous);
        for (previous + 1..i) |j| {
            inputs[j] = from + (at - from) * @as(f64, @floatFromInt(j - previous)) / gap;
        }
        previous = i;
    }
    var index: usize = 0;
    while (index + 2 < count and inputs[index + 1].? <= x) index += 1;
    const x0 = inputs[index].?;
    const x1 = inputs[index + 1].?;
    if (x1 == x0) return outputs[index + 1];
    return outputs[index] + (outputs[index + 1] - outputs[index]) * (x - x0) / (x1 - x0);
}
