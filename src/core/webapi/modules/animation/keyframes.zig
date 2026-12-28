//! Keyframe argument processing and value interpolation.
//! https://drafts.csswg.org/web-animations-1/#processing-a-keyframes-argument

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const timing = @import("timing.zig");

pub const Property = struct {
    /// IDL attribute name, e.g. `backgroundColor` or `--x`.
    name: []const u8,
    value: []const u8,
};

pub const Keyframe = struct {
    offset: ?f64 = null,
    computed_offset: f64 = 0,
    easing: []const u8 = "linear",
    composite: []const u8 = "auto",
    properties: []const Property = &.{},
};

fn isMember(name: []const u8) bool {
    return std.mem.eql(u8, name, "offset") or std.mem.eql(u8, name, "easing") or
        std.mem.eql(u8, name, "composite") or std.mem.eql(u8, name, "computedOffset");
}

fn string(value: js.Value, frame: *Frame) ![]const u8 {
    const local = frame.js.local orelse return error.NotHandled;
    return frame.dupeString(try local.jsValueToZig([]const u8, value));
}

fn offsetOf(value: js.Value) !?f64 {
    if (value.isNull() or value.isUndefined()) return null;
    const offset = try value.toF64();
    if (!std.math.isFinite(offset) or offset < 0 or offset > 1) return error.TypeError;
    return offset;
}

fn easingOf(value: js.Value, frame: *Frame) ![]const u8 {
    const text = try string(value, frame);
    if (!timing.isValidEasing(text)) return error.TypeError;
    return text;
}

fn compositeOf(value: js.Value, frame: *Frame) ![]const u8 {
    const text = try string(value, frame);
    for ([_][]const u8{ "replace", "add", "accumulate", "auto" }) |known| {
        if (std.mem.eql(u8, text, known)) return text;
    }
    return error.TypeError;
}

/// Accepts both the array-of-keyframes and the property-indexed forms.
pub fn parse(argument: ?js.Value, frame: *Frame) ![]const Keyframe {
    const value = argument orelse return &.{};
    if (value.isNull() or value.isUndefined()) return &.{};
    if (!value.isObject()) return error.TypeError;

    var frames: std.ArrayList(Keyframe) = .empty;
    if (value.isArray()) {
        const array = value.toArray();
        for (0..array.len()) |i| {
            try frames.append(frame.arena, try single(try array.get(@intCast(i)), frame));
        }
    } else {
        try indexed(value.toObject(), &frames, frame);
    }
    try computeOffsets(frames.items);
    return frames.items;
}

fn single(value: js.Value, frame: *Frame) !Keyframe {
    var result = Keyframe{};
    if (value.isNull() or value.isUndefined()) return result;
    if (!value.isObject()) return error.TypeError;
    const object = value.toObject();

    var properties: std.ArrayList(Property) = .empty;
    var names = try object.nameIterator();
    while (try names.next()) |raw| {
        const name = try frame.dupeString(raw);
        const member = try object.get(name);
        if (member.isUndefined()) continue;
        if (std.mem.eql(u8, name, "offset")) {
            result.offset = try offsetOf(member);
        } else if (std.mem.eql(u8, name, "easing")) {
            result.easing = try easingOf(member, frame);
        } else if (std.mem.eql(u8, name, "composite")) {
            result.composite = try compositeOf(member, frame);
        } else if (!isMember(name)) {
            try properties.append(frame.arena, .{ .name = name, .value = try string(member, frame) });
        }
    }
    result.properties = properties.items;
    return result;
}

fn itemCount(value: js.Value) usize {
    return if (value.isArray()) value.toArray().len() else 1;
}

fn itemAt(value: js.Value, index: usize) !js.Value {
    return if (value.isArray()) value.toArray().get(@intCast(index)) else value;
}

const Sparse = struct {
    position: f64,
    properties: std.ArrayList(Property) = .empty,

    fn lessThan(_: void, a: Sparse, b: Sparse) bool {
        return a.position < b.position;
    }
};

/// `{opacity: [0, 1], color: "red"}`: each property is spread evenly, then
/// values sharing a position are merged into one keyframe.
fn indexed(object: js.Object, frames: *std.ArrayList(Keyframe), frame: *Frame) !void {
    var merged: std.ArrayList(Sparse) = .empty;
    var names = try object.nameIterator();
    while (try names.next()) |raw| {
        const name = try frame.dupeString(raw);
        if (isMember(name)) continue;
        const member = try object.get(name);
        if (member.isUndefined()) continue;
        const count = itemCount(member);
        for (0..count) |i| {
            const position: f64 = if (count == 1) 1 else @as(f64, @floatFromInt(i)) / @as(f64, @floatFromInt(count - 1));
            const slot = for (merged.items) |*existing| {
                if (existing.position == position) break existing;
            } else blk: {
                try merged.append(frame.arena, .{ .position = position });
                break :blk &merged.items[merged.items.len - 1];
            };
            try slot.properties.append(frame.arena, .{ .name = name, .value = try string(try itemAt(member, i), frame) });
        }
    }
    std.mem.sort(Sparse, merged.items, {}, Sparse.lessThan);
    for (merged.items) |item| try frames.append(frame.arena, .{ .properties = item.properties.items });

    const offsets = try object.get("offset");
    const easings = try object.get("easing");
    const composites = try object.get("composite");
    for (frames.items, 0..) |*keyframe, i| {
        if (!offsets.isUndefined() and i < itemCount(offsets)) keyframe.offset = try offsetOf(try itemAt(offsets, i));
        if (!easings.isUndefined() and itemCount(easings) > 0) {
            keyframe.easing = try easingOf(try itemAt(easings, i % itemCount(easings)), frame);
        }
        if (!composites.isUndefined() and itemCount(composites) > 0) {
            keyframe.composite = try compositeOf(try itemAt(composites, i % itemCount(composites)), frame);
        }
    }
}

/// Offsets must be non-decreasing; missing ones are spaced evenly.
fn computeOffsets(frames: []Keyframe) !void {
    var last: f64 = 0;
    for (frames) |keyframe| {
        const offset = keyframe.offset orelse continue;
        if (offset < last) return error.TypeError;
        last = offset;
    }
    if (frames.len == 0) return;

    for (frames) |*keyframe| keyframe.computed_offset = keyframe.offset orelse std.math.nan(f64);
    if (std.math.isNan(frames[frames.len - 1].computed_offset)) frames[frames.len - 1].computed_offset = 1;
    if (frames.len > 1 and std.math.isNan(frames[0].computed_offset)) frames[0].computed_offset = 0;

    var previous: usize = 0;
    for (1..frames.len) |i| {
        const at = frames[i].computed_offset;
        if (std.math.isNan(at)) continue;
        const from = frames[previous].computed_offset;
        const gap: f64 = @floatFromInt(i - previous);
        for (previous + 1..i) |j| {
            frames[j].computed_offset = from + (at - from) * @as(f64, @floatFromInt(j - previous)) / gap;
        }
        previous = i;
    }
}

/// The CSS property name for an IDL attribute name.
pub fn cssName(name: []const u8, frame: *Frame) ![]const u8 {
    if (std.mem.startsWith(u8, name, "--")) return name;
    if (std.mem.eql(u8, name, "cssFloat")) return "float";
    if (std.mem.eql(u8, name, "cssOffset")) return "offset";
    var out: std.ArrayList(u8) = .empty;
    for (name) |c| {
        if (std.ascii.isUpper(c)) try out.append(frame.call_arena, '-');
        try out.append(frame.call_arena, std.ascii.toLower(c));
    }
    return out.items;
}

/// The value of `name` at `progress`, or null when no keyframe declares it.
pub fn valueAt(frames: []const Keyframe, name: []const u8, progress: f64, frame: *Frame) !?[]const u8 {
    var from: ?struct { offset: f64, value: []const u8, easing: []const u8 } = null;
    for (frames) |keyframe| {
        const value = for (keyframe.properties) |property| {
            if (std.mem.eql(u8, property.name, name)) break property.value;
        } else continue;

        if (keyframe.computed_offset <= progress) {
            from = .{ .offset = keyframe.computed_offset, .value = value, .easing = keyframe.easing };
            continue;
        }
        const start = from orelse return value;
        const span = keyframe.computed_offset - start.offset;
        const local = if (span == 0) 1 else (progress - start.offset) / span;
        return try interpolate(start.value, value, timing.ease(start.easing, local), frame);
    }
    return if (from) |last| last.value else null;
}

const Token = struct { start: usize, end: usize };

fn nextNumber(text: []const u8, from: usize) ?Token {
    var i = from;
    while (i < text.len) : (i += 1) {
        var end = i;
        if (text[end] == '-' or text[end] == '+') end += 1;
        if (end < text.len and text[end] == '.') end += 1;
        if (end >= text.len or !std.ascii.isDigit(text[end])) continue;
        while (end < text.len and (std.ascii.isDigit(text[end]) or text[end] == '.')) end += 1;
        return .{ .start = i, .end = end };
    }
    return null;
}

/// Interpolate values that differ only in their numbers (lengths, percentages,
/// functional colors, transform lists). Anything else switches at the midpoint.
pub fn interpolate(a: []const u8, b: []const u8, progress: f64, frame: *Frame) ![]const u8 {
    const discrete = if (progress < 0.5) a else b;
    if (std.mem.indexOfScalar(u8, a, '#') != null or std.mem.indexOfScalar(u8, b, '#') != null) return discrete;

    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    var j: usize = 0;
    while (true) {
        const x = nextNumber(a, i);
        const y = nextNumber(b, j);
        if (x == null or y == null) {
            if (x != null or y != null or !std.mem.eql(u8, a[i..], b[j..])) return discrete;
            try out.appendSlice(frame.call_arena, a[i..]);
            return out.items;
        }
        const prefix = a[i..x.?.start];
        if (!std.mem.eql(u8, prefix, b[j..y.?.start])) return discrete;
        const from = std.fmt.parseFloat(f64, a[x.?.start..x.?.end]) catch return discrete;
        const to = std.fmt.parseFloat(f64, b[y.?.start..y.?.end]) catch return discrete;
        try out.appendSlice(frame.call_arena, prefix);
        try out.print(frame.call_arena, "{d}", .{from + (to - from) * progress});
        i = x.?.end;
        j = y.?.end;
    }
}
