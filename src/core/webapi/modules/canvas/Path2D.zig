//! Path2D. Curves are flattened to line segments as they are added, which is
//! what the rasterizer consumes. SVG elliptical arc commands are approximated by
//! a straight segment to their end point.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const PixelBuffer = @import("PixelBuffer.zig").PixelBuffer;
const color = @import("../../../browser/color.zig");

const Path2D = @This();

pub const Point = struct { x: f64, y: f64 };
const Subpath = struct { points: std.ArrayListUnmanaged(Point) = .empty, closed: bool = false };

const curve_segments = 24;

_arena: std.mem.Allocator,
_subpaths: std.ArrayListUnmanaged(Subpath) = .empty,

pub fn init(source: ?js.Value, frame: *Frame) !*Path2D {
    const self = try frame._factory.create(Path2D{ ._arena = frame._page.frame_arena });
    const value = source orelse return self;
    if (value.isString() != null) {
        try self.parseSvg(try value.toStringSlice());
    } else {
        try self.addPath(try value.toZig(*Path2D));
    }
    return self;
}

fn finite(values: []const f64) bool {
    for (values) |v| if (!std.math.isFinite(v)) return false;
    return true;
}

fn current(self: *const Path2D) ?Point {
    const items = self._subpaths.items;
    if (items.len == 0) return null;
    const last = items[items.len - 1];
    if (last.closed) return last.points.items[0];
    return last.points.items[last.points.items.len - 1];
}

fn begin(self: *Path2D, point: Point) !void {
    var subpath: Subpath = .{};
    try subpath.points.append(self._arena, point);
    try self._subpaths.append(self._arena, subpath);
}

fn append(self: *Path2D, point: Point) !void {
    const items = self._subpaths.items;
    if (items.len == 0) return self.begin(point);
    // Drawing after closePath() starts again at the closed subpath's origin.
    if (items[items.len - 1].closed) try self.begin(items[items.len - 1].points.items[0]);
    try self._subpaths.items[self._subpaths.items.len - 1].points.append(self._arena, point);
}

pub fn moveTo(self: *Path2D, x: f64, y: f64) !void {
    if (!finite(&.{ x, y })) return;
    try self.begin(.{ .x = x, .y = y });
}

pub fn lineTo(self: *Path2D, x: f64, y: f64) !void {
    if (!finite(&.{ x, y })) return;
    try self.append(.{ .x = x, .y = y });
}

pub fn closePath(self: *Path2D) void {
    const items = self._subpaths.items;
    if (items.len != 0) items[items.len - 1].closed = true;
}

pub fn rect(self: *Path2D, x: f64, y: f64, w: f64, h: f64) !void {
    if (!finite(&.{ x, y, w, h })) return;
    try self.begin(.{ .x = x, .y = y });
    try self.append(.{ .x = x + w, .y = y });
    try self.append(.{ .x = x + w, .y = y + h });
    try self.append(.{ .x = x, .y = y + h });
    self.closePath();
}

pub fn bezierCurveTo(self: *Path2D, c1x: f64, c1y: f64, c2x: f64, c2y: f64, x: f64, y: f64) !void {
    if (!finite(&.{ c1x, c1y, c2x, c2y, x, y })) return;
    if (self.current() == null) try self.begin(.{ .x = c1x, .y = c1y });
    const start = self.current().?;
    for (1..curve_segments + 1) |i| {
        const t = @as(f64, @floatFromInt(i)) / curve_segments;
        const u = 1 - t;
        try self.append(.{
            .x = u * u * u * start.x + 3 * u * u * t * c1x + 3 * u * t * t * c2x + t * t * t * x,
            .y = u * u * u * start.y + 3 * u * u * t * c1y + 3 * u * t * t * c2y + t * t * t * y,
        });
    }
}

pub fn quadraticCurveTo(self: *Path2D, cx: f64, cy: f64, x: f64, y: f64) !void {
    if (!finite(&.{ cx, cy, x, y })) return;
    if (self.current() == null) try self.begin(.{ .x = cx, .y = cy });
    const start = self.current().?;
    try self.bezierCurveTo(
        start.x + (cx - start.x) * 2 / 3,
        start.y + (cy - start.y) * 2 / 3,
        x + (cx - x) * 2 / 3,
        y + (cy - y) * 2 / 3,
        x,
        y,
    );
}

fn sweepAngle(start: f64, end: f64, ccw: bool) f64 {
    const tau = 2 * std.math.pi;
    const delta = if (ccw) start - end else end - start;
    const sweep = if (delta >= tau) tau else @mod(delta, tau);
    return if (ccw) -sweep else sweep;
}

fn addEllipse(self: *Path2D, x: f64, y: f64, rx: f64, ry: f64, rotation: f64, start: f64, end: f64, ccw: bool) !void {
    const sweep = sweepAngle(start, end, ccw);
    const steps: usize = @intFromFloat(@max(1, @ceil(@abs(sweep) / (2 * std.math.pi) * 64)));
    for (0..steps + 1) |i| {
        const angle = start + sweep * @as(f64, @floatFromInt(i)) / @as(f64, @floatFromInt(steps));
        const dx = rx * @cos(angle);
        const dy = ry * @sin(angle);
        try self.append(.{
            .x = x + dx * @cos(rotation) - dy * @sin(rotation),
            .y = y + dx * @sin(rotation) + dy * @cos(rotation),
        });
    }
}

pub fn arc(self: *Path2D, x: f64, y: f64, radius: f64, start: f64, end: f64, ccw: ?bool) !void {
    if (!finite(&.{ x, y, radius, start, end })) return;
    if (radius < 0) return error.IndexSizeError;
    try self.addEllipse(x, y, radius, radius, 0, start, end, ccw orelse false);
}

pub fn ellipse(self: *Path2D, x: f64, y: f64, rx: f64, ry: f64, rotation: f64, start: f64, end: f64, ccw: ?bool) !void {
    if (!finite(&.{ x, y, rx, ry, rotation, start, end })) return;
    if (rx < 0 or ry < 0) return error.IndexSizeError;
    try self.addEllipse(x, y, rx, ry, rotation, start, end, ccw orelse false);
}

pub fn arcTo(self: *Path2D, x1: f64, y1: f64, x2: f64, y2: f64, radius: f64) !void {
    if (!finite(&.{ x1, y1, x2, y2, radius })) return;
    if (radius < 0) return error.IndexSizeError;
    if (self.current() == null) try self.begin(.{ .x = x1, .y = y1 });
    const p0 = self.current().?;
    const ax = p0.x - x1;
    const ay = p0.y - y1;
    const bx = x2 - x1;
    const by = y2 - y1;
    const la = std.math.hypot(ax, ay);
    const lb = std.math.hypot(bx, by);
    const cross = ax * by - ay * bx;
    // Coincident or collinear points and a zero radius degrade to a line.
    if (la == 0 or lb == 0 or radius == 0 or @abs(cross) < 1e-9) return self.lineTo(x1, y1);

    const half = std.math.acos(std.math.clamp((ax * bx + ay * by) / (la * lb), -1, 1)) / 2;
    const distance = radius / @tan(half);
    const t0: Point = .{ .x = x1 + ax / la * distance, .y = y1 + ay / la * distance };
    const t1: Point = .{ .x = x1 + bx / lb * distance, .y = y1 + by / lb * distance };
    const mx = ax / la + bx / lb;
    const my = ay / la + by / lb;
    const to_centre = radius / @sin(half) / std.math.hypot(mx, my);
    const centre: Point = .{ .x = x1 + mx * to_centre, .y = y1 + my * to_centre };
    try self.lineTo(t0.x, t0.y);
    try self.addEllipse(
        centre.x,
        centre.y,
        radius,
        radius,
        0,
        std.math.atan2(t0.y - centre.y, t0.x - centre.x),
        std.math.atan2(t1.y - centre.y, t1.x - centre.x),
        cross > 0,
    );
}

pub fn roundRect(self: *Path2D, x: f64, y: f64, w: f64, h: f64, radii: ?js.Value) !void {
    if (!finite(&.{ x, y, w, h })) return;
    // A single number rounds all four corners; other radius forms stay square.
    var radius: f64 = 0;
    if (radii) |value| if (value.isNumber()) {
        radius = try value.toF64();
    };
    if (radius < 0) return error.RangeError;
    const left = @min(x, x + w);
    const top = @min(y, y + h);
    const width = @abs(w);
    const height = @abs(h);
    const r = @min(radius, @min(width, height) / 2);
    if (r == 0) return self.rect(left, top, width, height);
    const quarter = std.math.pi / 2.0;
    try self.begin(.{ .x = left + r, .y = top });
    try self.addEllipse(left + width - r, top + r, r, r, 0, -quarter, 0, false);
    try self.addEllipse(left + width - r, top + height - r, r, r, 0, 0, quarter, false);
    try self.addEllipse(left + r, top + height - r, r, r, 0, quarter, 2 * quarter, false);
    try self.addEllipse(left + r, top + r, r, r, 0, 2 * quarter, 3 * quarter, false);
    self.closePath();
}

pub fn addPath(self: *Path2D, other: *Path2D) !void {
    // Copy the count first so that adding a path to itself terminates.
    const count = other._subpaths.items.len;
    for (0..count) |i| {
        const source = other._subpaths.items[i];
        var subpath: Subpath = .{ .closed = source.closed };
        try subpath.points.appendSlice(self._arena, source.points.items);
        try self._subpaths.append(self._arena, subpath);
    }
}

const SvgScanner = struct {
    text: []const u8,
    index: usize = 0,

    fn skip(self: *SvgScanner) void {
        while (self.index < self.text.len and (std.ascii.isWhitespace(self.text[self.index]) or self.text[self.index] == ',')) self.index += 1;
    }

    fn command(self: *SvgScanner) ?u8 {
        self.skip();
        if (self.index >= self.text.len or !std.ascii.isAlphabetic(self.text[self.index])) return null;
        defer self.index += 1;
        return self.text[self.index];
    }

    fn number(self: *SvgScanner) ?f64 {
        self.skip();
        const start = self.index;
        var i = self.index;
        if (i < self.text.len and (self.text[i] == '+' or self.text[i] == '-')) i += 1;
        var dot = false;
        var exponent = false;
        while (i < self.text.len) : (i += 1) {
            const c = self.text[i];
            if (std.ascii.isDigit(c)) continue;
            if (c == '.' and !dot and !exponent) {
                dot = true;
            } else if ((c == 'e' or c == 'E') and !exponent and i > start) {
                exponent = true;
                if (i + 1 < self.text.len and (self.text[i + 1] == '+' or self.text[i + 1] == '-')) i += 1;
            } else break;
        }
        const value = std.fmt.parseFloat(f64, self.text[start..i]) catch return null;
        self.index = i;
        return value;
    }

    fn numbers(self: *SvgScanner, comptime count: usize) ?[count]f64 {
        var out: [count]f64 = undefined;
        for (&out) |*value| value.* = self.number() orelse return null;
        return out;
    }
};

/// Parsing stops at the first error and keeps what came before, as SVG requires.
fn parseSvg(self: *Path2D, text: []const u8) !void {
    var scanner: SvgScanner = .{ .text = text };
    var command = scanner.command() orelse return;
    if (command != 'M' and command != 'm') return;
    var cubic_control: ?Point = null;
    var quadratic_control: ?Point = null;
    while (true) {
        const origin: Point = self.current() orelse .{ .x = 0, .y = 0 };
        const relative = std.ascii.isLower(command);
        const ox: f64 = if (relative) origin.x else 0;
        const oy: f64 = if (relative) origin.y else 0;
        var next_cubic: ?Point = null;
        var next_quadratic: ?Point = null;
        switch (std.ascii.toUpper(command)) {
            'M' => {
                const p = scanner.numbers(2) orelse return;
                try self.moveTo(ox + p[0], oy + p[1]);
                // Further coordinate pairs are implicit line commands.
                command = if (relative) 'l' else 'L';
            },
            'L' => {
                const p = scanner.numbers(2) orelse return;
                try self.lineTo(ox + p[0], oy + p[1]);
            },
            'H' => {
                const x = scanner.number() orelse return;
                try self.lineTo(ox + x, origin.y);
            },
            'V' => {
                const y = scanner.number() orelse return;
                try self.lineTo(origin.x, oy + y);
            },
            'C' => {
                const p = scanner.numbers(6) orelse return;
                next_cubic = .{ .x = ox + p[2], .y = oy + p[3] };
                try self.bezierCurveTo(ox + p[0], oy + p[1], ox + p[2], oy + p[3], ox + p[4], oy + p[5]);
            },
            'S' => {
                const p = scanner.numbers(4) orelse return;
                const c1: Point = if (cubic_control) |c| .{ .x = 2 * origin.x - c.x, .y = 2 * origin.y - c.y } else origin;
                next_cubic = .{ .x = ox + p[0], .y = oy + p[1] };
                try self.bezierCurveTo(c1.x, c1.y, ox + p[0], oy + p[1], ox + p[2], oy + p[3]);
            },
            'Q' => {
                const p = scanner.numbers(4) orelse return;
                next_quadratic = .{ .x = ox + p[0], .y = oy + p[1] };
                try self.quadraticCurveTo(ox + p[0], oy + p[1], ox + p[2], oy + p[3]);
            },
            'T' => {
                const p = scanner.numbers(2) orelse return;
                const c: Point = if (quadratic_control) |q| .{ .x = 2 * origin.x - q.x, .y = 2 * origin.y - q.y } else origin;
                next_quadratic = c;
                try self.quadraticCurveTo(c.x, c.y, ox + p[0], oy + p[1]);
            },
            'A' => {
                const p = scanner.numbers(7) orelse return;
                try self.lineTo(ox + p[5], oy + p[6]);
            },
            'Z' => self.closePath(),
            else => return,
        }
        cubic_control = next_cubic;
        quadratic_control = next_quadratic;
        if (scanner.command()) |next| {
            command = next;
        } else if (std.ascii.toUpper(command) == 'Z') {
            return;
        }
    }
}

/// Fills the path by sampling pixel centres with source-over compositing.
pub fn fillInto(self: *const Path2D, buffer: *PixelBuffer, rgba: color.RGBA, even_odd: bool, scratch: std.mem.Allocator) !void {
    const Crossing = struct {
        x: f64,
        winding: i32,

        fn before(_: void, a: @This(), b: @This()) bool {
            return a.x < b.x;
        }
    };
    var crossings: std.ArrayListUnmanaged(Crossing) = .empty;
    for (0..buffer.height) |row| {
        const y = @as(f64, @floatFromInt(row)) + 0.5;
        crossings.clearRetainingCapacity();
        for (self._subpaths.items) |subpath| {
            const points = subpath.points.items;
            // Filling closes every subpath implicitly.
            for (points, 0..) |a, i| {
                const b = points[(i + 1) % points.len];
                if ((a.y <= y) == (b.y <= y)) continue;
                try crossings.append(scratch, .{
                    .x = a.x + (y - a.y) / (b.y - a.y) * (b.x - a.x),
                    .winding = if (b.y > a.y) 1 else -1,
                });
            }
        }
        std.mem.sort(Crossing, crossings.items, {}, Crossing.before);
        var winding: i32 = 0;
        for (crossings.items, 0..) |crossing, i| {
            winding += crossing.winding;
            const inside = if (even_odd) i % 2 == 0 else winding != 0;
            if (!inside or i + 1 >= crossings.items.len) continue;
            const left = @ceil(crossing.x - 0.5);
            const right = @ceil(crossings.items[i + 1].x - 0.5);
            if (right > left) buffer.fillRect(left, @floatFromInt(row), right - left, 1, rgba);
        }
    }
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Path2D);

    pub const Meta = struct {
        pub const name = "Path2D";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(Path2D.init, .{});
    pub const addPath = bridge.function(Path2D.addPath, .{});
    pub const closePath = bridge.function(Path2D.closePath, .{});
    pub const moveTo = bridge.function(Path2D.moveTo, .{});
    pub const lineTo = bridge.function(Path2D.lineTo, .{});
    pub const quadraticCurveTo = bridge.function(Path2D.quadraticCurveTo, .{});
    pub const bezierCurveTo = bridge.function(Path2D.bezierCurveTo, .{});
    pub const arcTo = bridge.function(Path2D.arcTo, .{ .dom_exception = true });
    pub const rect = bridge.function(Path2D.rect, .{});
    pub const roundRect = bridge.function(Path2D.roundRect, .{});
    pub const arc = bridge.function(Path2D.arc, .{ .dom_exception = true });
    pub const ellipse = bridge.function(Path2D.ellipse, .{ .dom_exception = true });
};
