const std = @import("std");

pub const Range = struct {
    start: u32,
    end: u32,
};

pub const Replacement = struct {
    start: u32,
    end: u32,
};

/// Clamp a selection to the index space exposed by the controls. Koko's
/// current text-control representation uses byte offsets; keeping the
/// normalization here prevents the two controls from drifting further apart.
pub fn clampRange(value_len: usize, start: u32, end: u32) Range {
    const len: u32 = @intCast(value_len);
    const clamped_start = @min(start, len);
    const clamped_end = @min(end, len);
    return if (clamped_end < clamped_start)
        .{ .start = clamped_end, .end = clamped_end }
    else
        .{ .start = clamped_start, .end = clamped_end };
}

pub fn setStart(value_len: usize, current_end: u32, requested: u32) Range {
    const start = @min(requested, @as(u32, @intCast(value_len)));
    return .{ .start = start, .end = @max(start, @min(current_end, @as(u32, @intCast(value_len)))) };
}

pub fn setEnd(value_len: usize, current_start: u32, requested: u32) Range {
    const end = @min(requested, @as(u32, @intCast(value_len)));
    return .{ .start = @min(current_start, end), .end = end };
}

pub fn replacementRange(value_len: usize, current_start: u32, current_end: u32, requested_start: ?u32, requested_end: ?u32) !Replacement {
    const current = clampRange(value_len, current_start, current_end);
    const start = @min(requested_start orelse current.start, @as(u32, @intCast(value_len)));
    const requested = @min(requested_end orelse current.end, @as(u32, @intCast(value_len)));
    if (requested < start) return error.IndexSizeError;
    return .{ .start = start, .end = requested };
}

pub const SelectionMode = enum { preserve, select, start, end };

pub fn parseSelectionMode(value: ?[]const u8) !SelectionMode {
    const mode = value orelse "preserve";
    if (std.mem.eql(u8, mode, "preserve")) return .preserve;
    if (std.mem.eql(u8, mode, "select")) return .select;
    if (std.mem.eql(u8, mode, "start")) return .start;
    if (std.mem.eql(u8, mode, "end")) return .end;
    return error.TypeError;
}

fn preserveStart(boundary: u32, replaced: Replacement, replacement_len: u32) u32 {
    if (boundary > replaced.end) {
        const removed: i64 = @intCast(replaced.end - replaced.start);
        const delta: i64 = @as(i64, @intCast(replacement_len)) - removed;
        return @intCast(@max(@as(i64, 0), @as(i64, @intCast(boundary)) + delta));
    }
    if (boundary > replaced.start) return replaced.start;
    return boundary;
}

fn preserveEnd(boundary: u32, replaced: Replacement, replacement_len: u32) u32 {
    if (boundary > replaced.end) {
        const removed: i64 = @intCast(replaced.end - replaced.start);
        const delta: i64 = @as(i64, @intCast(replacement_len)) - removed;
        return @intCast(@max(@as(i64, 0), @as(i64, @intCast(boundary)) + delta));
    }
    if (boundary > replaced.start) return replaced.start + replacement_len;
    return boundary;
}

pub fn afterReplacement(
    current: Range,
    replaced: Replacement,
    replacement_len: usize,
    mode: SelectionMode,
) Range {
    const replacement_end: u32 = replaced.start + @as(u32, @intCast(replacement_len));
    return switch (mode) {
        .select => .{ .start = replaced.start, .end = replacement_end },
        .start => .{ .start = replaced.start, .end = replaced.start },
        .end => .{ .start = replacement_end, .end = replacement_end },
        .preserve => .{
            .start = preserveStart(current.start, replaced, @intCast(replacement_len)),
            .end = preserveEnd(current.end, replaced, @intCast(replacement_len)),
        },
    };
}

test "text control selection clamps and normalizes ranges" {
    try std.testing.expectEqualDeep(Range{ .start = 2, .end = 2 }, clampRange(4, 9, 2));
    try std.testing.expectEqualDeep(Range{ .start = 3, .end = 4 }, setStart(4, 4, 3));
    try std.testing.expectEqualDeep(Range{ .start = 1, .end = 1 }, setEnd(4, 2, 1));
}

test "text control selection preserves unaffected and overlapping boundaries" {
    const replaced = Replacement{ .start = 2, .end = 5 };
    try std.testing.expectEqualDeep(
        Range{ .start = 0, .end = 9 },
        afterReplacement(.{ .start = 0, .end = 8 }, replaced, 4, .preserve),
    );
    try std.testing.expectEqualDeep(
        Range{ .start = 2, .end = 6 },
        afterReplacement(.{ .start = 3, .end = 4 }, replaced, 4, .preserve),
    );
}

test "text control selection rejects a reversed replacement range" {
    try std.testing.expectError(error.IndexSizeError, replacementRange(8, 0, 0, 6, 2));
}

test "text control selection rejects unknown selection modes" {
    try std.testing.expectError(error.TypeError, parseSelectionMode("invalid"));
}
