//! HTML "select an image source" for `img[srcset]` and `img[sizes]`.
//! `sizes` lengths are limited to px, vw, em and rem; anything else, such as
//! calc(), counts as absent. `<picture>` is not handled here.

const std = @import("std");

pub const Selected = struct {
    url: []const u8,
    /// Image pixels per CSS pixel, which scales the natural size down.
    density: f64 = 1,
};

pub const Environment = struct {
    viewport_width: f64,
    device_pixel_ratio: f64,
    /// Evaluates a parenthesized media condition.
    context: *const anyopaque,
    matches: *const fn (context: *const anyopaque, condition: []const u8) bool,
};

const whitespace = " \t\r\n\x0c";

/// The source to load, or null when neither attribute names one.
pub fn select(src: []const u8, srcset: []const u8, sizes: []const u8, env: Environment) ?Selected {
    var best: ?Selected = null;
    var has_width = false;
    var has_1x = false;
    var source_width: ?f64 = null;

    var it: Iterator = .{ .input = srcset };
    while (it.next()) |candidate| {
        const density = switch (candidate.descriptor) {
            .density => |d| d,
            .width => |w| blk: {
                has_width = true;
                source_width = source_width orelse sourceSize(sizes, env);
                break :blk @as(f64, @floatFromInt(w)) / @max(source_width.?, 1);
            },
        };
        if (density == 1) has_1x = true;
        consider(&best, .{ .url = candidate.url, .density = density }, env.device_pixel_ratio);
    }

    // src stands in as the 1x candidate of a density-only set.
    if (src.len != 0 and !has_width and !has_1x) {
        consider(&best, .{ .url = src }, env.device_pixel_ratio);
    }
    return best;
}

/// Prefer the smallest density that covers the screen, else the largest. The
/// first of equal densities wins.
fn consider(best: *?Selected, next: Selected, target: f64) void {
    const current = best.* orelse {
        best.* = next;
        return;
    };
    const better = if (current.density >= target)
        next.density >= target and next.density < current.density
    else
        next.density > current.density;
    if (better) best.* = next;
}

const Descriptor = union(enum) { density: f64, width: u32 };

const Candidate = struct {
    url: []const u8,
    descriptor: Descriptor,
};

const Iterator = struct {
    input: []const u8,
    pos: usize = 0,

    fn next(self: *Iterator) ?Candidate {
        const input = self.input;
        while (true) {
            while (self.pos < input.len and
                (input[self.pos] == ',' or std.mem.indexOfScalar(u8, whitespace, input[self.pos]) != null)) self.pos += 1;
            if (self.pos >= input.len) return null;

            const start = self.pos;
            while (self.pos < input.len and std.mem.indexOfScalar(u8, whitespace, input[self.pos]) == null) self.pos += 1;
            var url = input[start..self.pos];

            // Trailing commas end the candidate with no descriptor. Commas
            // inside a URL, as in data: URLs, stay part of it.
            if (url[url.len - 1] == ',') {
                url = std.mem.trimEnd(u8, url, ",");
                return .{ .url = url, .descriptor = .{ .density = 1 } };
            }

            const descriptors_start = self.pos;
            var depth: usize = 0;
            while (self.pos < input.len) : (self.pos += 1) {
                switch (input[self.pos]) {
                    '(' => depth += 1,
                    ')' => depth -|= 1,
                    ',' => if (depth == 0) break,
                    else => {},
                }
            }
            if (parseDescriptor(input[descriptors_start..self.pos])) |descriptor| {
                return .{ .url = url, .descriptor = descriptor };
            }
            // An invalid descriptor drops the candidate.
        }
    }

    /// Null for a descriptor list that invalidates its candidate.
    fn parseDescriptor(raw: []const u8) ?Descriptor {
        var tokens = std.mem.tokenizeAny(u8, raw, whitespace);
        var result: ?Descriptor = null;
        while (tokens.next()) |token| {
            if (token.len < 2) return null;
            const number = token[0 .. token.len - 1];
            switch (token[token.len - 1]) {
                'w' => {
                    const width = std.fmt.parseInt(u32, number, 10) catch return null;
                    if (width == 0 or result != null) return null;
                    result = .{ .width = width };
                },
                'x' => {
                    const density = std.fmt.parseFloat(f64, number) catch return null;
                    if (!std.math.isFinite(density) or density < 0 or result != null) return null;
                    result = .{ .density = density };
                },
                // Reserved for a future height descriptor; ignored.
                'h' => {},
                else => return null,
            }
        }
        return result orelse .{ .density = 1 };
    }
};

fn sourceSize(sizes: []const u8, env: Environment) f64 {
    var entries = std.mem.splitScalar(u8, sizes, ',');
    while (entries.next()) |raw| {
        const entry = std.mem.trim(u8, raw, whitespace);
        if (entry.len == 0) continue;
        // The length is the last component; what precedes it is the condition.
        const split = std.mem.lastIndexOfAny(u8, entry, whitespace);
        const length = parseLength(if (split) |at| entry[at + 1 ..] else entry, env) orelse continue;
        if (split) |at| {
            const condition = std.mem.trim(u8, entry[0..at], whitespace);
            if (!env.matches(env.context, condition)) continue;
        }
        return length;
    }
    return env.viewport_width;
}

fn parseLength(value: []const u8, env: Environment) ?f64 {
    const units = [_]struct { suffix: []const u8, scale: f64 }{
        .{ .suffix = "px", .scale = 1 },
        .{ .suffix = "vw", .scale = env.viewport_width / 100 },
        .{ .suffix = "rem", .scale = 16 },
        .{ .suffix = "em", .scale = 16 },
    };
    for (units) |unit| {
        if (!std.ascii.endsWithIgnoreCase(value, unit.suffix)) continue;
        const number = std.fmt.parseFloat(f64, value[0 .. value.len - unit.suffix.len]) catch return null;
        return if (std.math.isFinite(number) and number >= 0) number * unit.scale else null;
    }
    return if (std.mem.eql(u8, value, "0")) 0 else null;
}

fn testMatches(_: *const anyopaque, condition: []const u8) bool {
    return std.mem.eql(u8, condition, "(yes)");
}

fn testEnv(dpr: f64) Environment {
    return .{ .viewport_width = 1000, .device_pixel_ratio = dpr, .context = "", .matches = testMatches };
}

fn expectSelected(url: []const u8, density: f64, selected: ?Selected) !void {
    try std.testing.expectEqualStrings(url, selected.?.url);
    try std.testing.expectEqual(density, selected.?.density);
}

test "SrcSet: density descriptors" {
    const set = "a.png, b.png 2x,c.png 3x";
    try expectSelected("a.png", 1, select("", set, "", testEnv(1)));
    try expectSelected("b.png", 2, select("", set, "", testEnv(2)));
    try expectSelected("c.png", 3, select("", set, "", testEnv(4)));
    // src is the 1x candidate only when the set has none.
    try expectSelected("src.png", 1, select("src.png", "b.png 2x", "", testEnv(1)));
    try expectSelected("a.png", 1, select("src.png", set, "", testEnv(1)));
}

test "SrcSet: width descriptors use the source size" {
    const set = "s.png 500w, l.png 1000w";
    try expectSelected("l.png", 1, select("src.png", set, "", testEnv(1)));
    try expectSelected("s.png", 1, select("", set, "50vw", testEnv(1)));
    try expectSelected("l.png", 2, select("", set, "(no) 100px, (yes) 500px, 100vw", testEnv(2)));
    // An unsupported length is skipped, leaving the viewport width.
    try expectSelected("l.png", 1, select("", set, "calc(50vw)", testEnv(1)));
}

test "SrcSet: URLs may hold commas and bad candidates are dropped" {
    try expectSelected("data:,x", 1, select("", "data:,x 1x", "", testEnv(1)));
    try expectSelected("good.png", 1, select("", "bad.png 2q, good.png", "", testEnv(1)));
    try std.testing.expect(select("", " , ", "", testEnv(1)) == null);
}
