// Pure SVG geometry: number scanning, transform lists, path data and shape
// outlines. Nothing here depends on the DOM, so it can be tested on its own.
// https://svgwg.org/svg2-draft/paths.html, https://drafts.csswg.org/css-transforms-1/

const std = @import("std");

const Allocator = std.mem.Allocator;
const math = std.math;

pub const Point = struct { x: f64, y: f64 };

/// 2D affine transform, mapping (x, y) to (a*x + c*y + e, b*x + d*y + f).
pub const Affine = struct {
    a: f64 = 1,
    b: f64 = 0,
    c: f64 = 0,
    d: f64 = 1,
    e: f64 = 0,
    f: f64 = 0,

    /// The transform that applies `inner` first and `outer` second.
    pub fn multiply(outer: Affine, inner: Affine) Affine {
        return .{
            .a = outer.a * inner.a + outer.c * inner.b,
            .b = outer.b * inner.a + outer.d * inner.b,
            .c = outer.a * inner.c + outer.c * inner.d,
            .d = outer.b * inner.c + outer.d * inner.d,
            .e = outer.a * inner.e + outer.c * inner.f + outer.e,
            .f = outer.b * inner.e + outer.d * inner.f + outer.f,
        };
    }

    pub fn apply(self: Affine, p: Point) Point {
        return .{ .x = self.a * p.x + self.c * p.y + self.e, .y = self.b * p.x + self.d * p.y + self.f };
    }

    pub fn translate(x: f64, y: f64) Affine {
        return .{ .e = x, .f = y };
    }

    pub fn scale(x: f64, y: f64) Affine {
        return .{ .a = x, .d = y };
    }

    pub fn rotate(degrees: f64) Affine {
        const r = math.degreesToRadians(degrees);
        return .{ .a = @cos(r), .b = @sin(r), .c = -@sin(r), .d = @cos(r) };
    }

    pub fn skewX(degrees: f64) Affine {
        return .{ .c = @tan(math.degreesToRadians(degrees)) };
    }

    pub fn skewY(degrees: f64) Affine {
        return .{ .b = @tan(math.degreesToRadians(degrees)) };
    }
};

/// Reader for the comma/whitespace separated number grammar of SVG, where
/// "1.5.5" is two numbers and "-" also separates.
pub const Scanner = struct {
    input: []const u8,
    pos: usize = 0,

    pub fn skipSeparators(self: *Scanner) void {
        while (self.pos < self.input.len) : (self.pos += 1) {
            switch (self.input[self.pos]) {
                ' ', '\t', '\r', '\n', 0x0c, ',' => {},
                else => return,
            }
        }
    }

    pub fn done(self: *Scanner) bool {
        self.skipSeparators();
        return self.pos >= self.input.len;
    }

    fn peekAt(self: *const Scanner, index: usize) u8 {
        return if (index < self.input.len) self.input[index] else 0;
    }

    fn digits(self: *const Scanner, start: usize) usize {
        var i = start;
        while (std.ascii.isDigit(self.peekAt(i))) i += 1;
        return i;
    }

    pub fn number(self: *Scanner) ?f64 {
        self.skipSeparators();
        var i = self.pos;
        if (self.peekAt(i) == '+' or self.peekAt(i) == '-') i += 1;
        const int_end = self.digits(i);
        var has_digits = int_end > i;
        i = int_end;
        if (self.peekAt(i) == '.') {
            const frac_end = self.digits(i + 1);
            has_digits = has_digits or frac_end > i + 1;
            i = frac_end;
        }
        if (!has_digits) return null;
        if (self.peekAt(i) == 'e' or self.peekAt(i) == 'E') {
            var j = i + 1;
            if (self.peekAt(j) == '+' or self.peekAt(j) == '-') j += 1;
            const exp_end = self.digits(j);
            if (exp_end > j) i = exp_end;
        }
        const value = std.fmt.parseFloat(f64, self.input[self.pos..i]) catch return null;
        if (!math.isFinite(value)) return null;
        self.pos = i;
        return value;
    }

    /// An arc flag is a single "0" or "1", with no separator required.
    fn flag(self: *Scanner) ?bool {
        self.skipSeparators();
        const ch = self.peekAt(self.pos);
        if (ch != '0' and ch != '1') return null;
        self.pos += 1;
        return ch == '1';
    }
};

pub const TransformKind = enum(u16) { unknown = 0, matrix = 1, translate = 2, scale = 3, rotate = 4, skew_x = 5, skew_y = 6 };

pub const TransformItem = struct {
    kind: TransformKind = .matrix,
    matrix: Affine = .{},
    angle: f64 = 0,
    /// Rotation center.
    cx: f64 = 0,
    cy: f64 = 0,

    pub fn translate(x: f64, y: f64) TransformItem {
        return .{ .kind = .translate, .matrix = Affine.translate(x, y) };
    }

    pub fn scale(x: f64, y: f64) TransformItem {
        return .{ .kind = .scale, .matrix = Affine.scale(x, y) };
    }

    pub fn rotate(angle: f64, cx: f64, cy: f64) TransformItem {
        const m = Affine.translate(cx, cy).multiply(Affine.rotate(angle)).multiply(Affine.translate(-cx, -cy));
        return .{ .kind = .rotate, .matrix = m, .angle = angle, .cx = cx, .cy = cy };
    }

    pub fn skewX(angle: f64) TransformItem {
        return .{ .kind = .skew_x, .matrix = Affine.skewX(angle), .angle = angle };
    }

    pub fn skewY(angle: f64) TransformItem {
        return .{ .kind = .skew_y, .matrix = Affine.skewY(angle), .angle = angle };
    }

    pub fn write(self: TransformItem, writer: *std.Io.Writer) !void {
        const m = self.matrix;
        switch (self.kind) {
            .unknown => {},
            .matrix => try writer.print("matrix({d} {d} {d} {d} {d} {d})", .{ m.a, m.b, m.c, m.d, m.e, m.f }),
            .translate => try writer.print("translate({d} {d})", .{ m.e, m.f }),
            .scale => try writer.print("scale({d} {d})", .{ m.a, m.d }),
            .rotate => try writer.print("rotate({d} {d} {d})", .{ self.angle, self.cx, self.cy }),
            .skew_x => try writer.print("skewX({d})", .{self.angle}),
            .skew_y => try writer.print("skewY({d})", .{self.angle}),
        }
    }
};

/// Iterates the functions of a `transform` attribute. Stops at the first
/// malformed one, keeping those already returned.
pub const TransformIterator = struct {
    scanner: Scanner,

    pub fn init(input: []const u8) TransformIterator {
        return .{ .scanner = .{ .input = input } };
    }

    pub fn next(self: *TransformIterator) ?TransformItem {
        const s = &self.scanner;
        s.skipSeparators();
        const start = s.pos;
        while (s.pos < s.input.len and std.ascii.isAlphabetic(s.input[s.pos])) s.pos += 1;
        const name = s.input[start..s.pos];
        s.skipSeparators();
        if (s.pos >= s.input.len or s.input[s.pos] != '(') return null;
        s.pos += 1;

        var args: [6]f64 = undefined;
        var count: usize = 0;
        while (count < args.len) : (count += 1) {
            args[count] = s.number() orelse break;
        }
        s.skipSeparators();
        if (s.pos >= s.input.len or s.input[s.pos] != ')') return null;
        s.pos += 1;

        const eql = std.mem.eql;
        if (eql(u8, name, "matrix") and count == 6) {
            return .{ .matrix = .{ .a = args[0], .b = args[1], .c = args[2], .d = args[3], .e = args[4], .f = args[5] } };
        }
        if (eql(u8, name, "translate") and (count == 1 or count == 2)) return TransformItem.translate(args[0], if (count == 2) args[1] else 0);
        if (eql(u8, name, "scale") and (count == 1 or count == 2)) return TransformItem.scale(args[0], if (count == 2) args[1] else args[0]);
        if (eql(u8, name, "rotate") and count == 1) return TransformItem.rotate(args[0], 0, 0);
        if (eql(u8, name, "rotate") and count == 3) return TransformItem.rotate(args[0], args[1], args[2]);
        if (eql(u8, name, "skewX") and count == 1) return TransformItem.skewX(args[0]);
        if (eql(u8, name, "skewY") and count == 1) return TransformItem.skewY(args[0]);
        return null;
    }
};

pub fn parseTransform(input: []const u8) Affine {
    var result: Affine = .{};
    var it = TransformIterator.init(input);
    while (it.next()) |item| result = result.multiply(item.matrix);
    return result;
}

pub const Box = struct {
    x: f64 = 0,
    y: f64 = 0,
    width: f64 = 0,
    height: f64 = 0,
};

pub const Bounds = struct {
    min_x: f64 = math.inf(f64),
    min_y: f64 = math.inf(f64),
    max_x: f64 = -math.inf(f64),
    max_y: f64 = -math.inf(f64),

    pub fn add(self: *Bounds, p: Point) void {
        self.min_x = @min(self.min_x, p.x);
        self.min_y = @min(self.min_y, p.y);
        self.max_x = @max(self.max_x, p.x);
        self.max_y = @max(self.max_y, p.y);
    }

    pub fn addBox(self: *Bounds, box: Box, transform: Affine) void {
        self.add(transform.apply(.{ .x = box.x, .y = box.y }));
        self.add(transform.apply(.{ .x = box.x + box.width, .y = box.y }));
        self.add(transform.apply(.{ .x = box.x + box.width, .y = box.y + box.height }));
        self.add(transform.apply(.{ .x = box.x, .y = box.y + box.height }));
    }

    pub fn toBox(self: Bounds) Box {
        if (self.min_x > self.max_x) return .{};
        return .{ .x = self.min_x, .y = self.min_y, .width = self.max_x - self.min_x, .height = self.max_y - self.min_y };
    }
};

/// Segments used to flatten each curve.
const curve_steps = 32;

/// A flattened outline: polyline subpaths.
pub const Outline = struct {
    arena: Allocator,
    subpaths: std.ArrayList(Subpath) = .empty,
    current: Point = .{ .x = 0, .y = 0 },
    start: Point = .{ .x = 0, .y = 0 },
    open: bool = false,

    pub const Subpath = struct {
        points: std.ArrayList(Point) = .empty,
        closed: bool = false,
    };

    pub fn moveTo(self: *Outline, p: Point) !void {
        self.current = p;
        self.start = p;
        self.open = false;
    }

    pub fn lineTo(self: *Outline, p: Point) !void {
        if (!self.open) {
            var subpath: Subpath = .{};
            try subpath.points.append(self.arena, self.current);
            try self.subpaths.append(self.arena, subpath);
            self.open = true;
        }
        try self.subpaths.items[self.subpaths.items.len - 1].points.append(self.arena, p);
        self.current = p;
    }

    pub fn close(self: *Outline) !void {
        if (self.open) {
            try self.lineTo(self.start);
            self.subpaths.items[self.subpaths.items.len - 1].closed = true;
        }
        self.current = self.start;
        self.open = false;
    }

    pub fn cubicTo(self: *Outline, c1: Point, c2: Point, end: Point) !void {
        const from = self.current;
        for (1..curve_steps + 1) |i| {
            const t = @as(f64, @floatFromInt(i)) / curve_steps;
            const u = 1 - t;
            try self.lineTo(.{
                .x = u * u * u * from.x + 3 * u * u * t * c1.x + 3 * u * t * t * c2.x + t * t * t * end.x,
                .y = u * u * u * from.y + 3 * u * u * t * c1.y + 3 * u * t * t * c2.y + t * t * t * end.y,
            });
        }
    }

    pub fn quadraticTo(self: *Outline, c: Point, end: Point) !void {
        const from = self.current;
        for (1..curve_steps + 1) |i| {
            const t = @as(f64, @floatFromInt(i)) / curve_steps;
            const u = 1 - t;
            try self.lineTo(.{
                .x = u * u * from.x + 2 * u * t * c.x + t * t * end.x,
                .y = u * u * from.y + 2 * u * t * c.y + t * t * end.y,
            });
        }
    }

    /// Endpoint-parameterized elliptical arc, converted as in the SVG
    /// implementation notes.
    pub fn arcTo(self: *Outline, rx_in: f64, ry_in: f64, rotation: f64, large: bool, sweep: bool, end: Point) !void {
        const from = self.current;
        var rx = @abs(rx_in);
        var ry = @abs(ry_in);
        if (from.x == end.x and from.y == end.y) return;
        if (rx == 0 or ry == 0) return self.lineTo(end);

        const phi = math.degreesToRadians(rotation);
        const cos = @cos(phi);
        const sin = @sin(phi);
        const dx = (from.x - end.x) / 2;
        const dy = (from.y - end.y) / 2;
        const x1 = cos * dx + sin * dy;
        const y1 = -sin * dx + cos * dy;

        const lambda = (x1 * x1) / (rx * rx) + (y1 * y1) / (ry * ry);
        if (lambda > 1) {
            const s = @sqrt(lambda);
            rx *= s;
            ry *= s;
        }
        const num = rx * rx * ry * ry - rx * rx * y1 * y1 - ry * ry * x1 * x1;
        const den = rx * rx * y1 * y1 + ry * ry * x1 * x1;
        var coef = @sqrt(@max(0, num / den));
        if (large == sweep) coef = -coef;
        const cx1 = coef * rx * y1 / ry;
        const cy1 = -coef * ry * x1 / rx;
        const cx = cos * cx1 - sin * cy1 + (from.x + end.x) / 2;
        const cy = sin * cx1 + cos * cy1 + (from.y + end.y) / 2;

        const theta = math.atan2((y1 - cy1) / ry, (x1 - cx1) / rx);
        var delta = math.atan2((-y1 - cy1) / ry, (-x1 - cx1) / rx) - theta;
        if (sweep and delta < 0) delta += 2 * math.pi;
        if (!sweep and delta > 0) delta -= 2 * math.pi;

        const steps: usize = @intFromFloat(@ceil(@abs(delta) / (math.pi / 2.0) * curve_steps));
        for (1..@max(steps, 1)) |i| {
            const a = theta + delta * @as(f64, @floatFromInt(i)) / @as(f64, @floatFromInt(steps));
            try self.lineTo(.{
                .x = cx + rx * @cos(a) * cos - ry * @sin(a) * sin,
                .y = cy + rx * @cos(a) * sin + ry * @sin(a) * cos,
            });
        }
        try self.lineTo(end);
    }

    pub fn rect(self: *Outline, x: f64, y: f64, w: f64, h: f64, rx_in: f64, ry_in: f64) !void {
        if (w <= 0 or h <= 0) return;
        const rx = @min(rx_in, w / 2);
        const ry = @min(ry_in, h / 2);
        if (rx <= 0 or ry <= 0) {
            try self.moveTo(.{ .x = x, .y = y });
            try self.lineTo(.{ .x = x + w, .y = y });
            try self.lineTo(.{ .x = x + w, .y = y + h });
            try self.lineTo(.{ .x = x, .y = y + h });
            return self.close();
        }
        try self.moveTo(.{ .x = x + rx, .y = y });
        try self.lineTo(.{ .x = x + w - rx, .y = y });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = x + w, .y = y + ry });
        try self.lineTo(.{ .x = x + w, .y = y + h - ry });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = x + w - rx, .y = y + h });
        try self.lineTo(.{ .x = x + rx, .y = y + h });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = x, .y = y + h - ry });
        try self.lineTo(.{ .x = x, .y = y + ry });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = x + rx, .y = y });
        try self.close();
    }

    /// Starts at three o'clock and runs clockwise, as the spec's equivalent path does.
    pub fn ellipse(self: *Outline, cx: f64, cy: f64, rx: f64, ry: f64) !void {
        if (rx <= 0 or ry <= 0) return;
        try self.moveTo(.{ .x = cx + rx, .y = cy });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = cx, .y = cy + ry });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = cx - rx, .y = cy });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = cx, .y = cy - ry });
        try self.arcTo(rx, ry, 0, false, true, .{ .x = cx + rx, .y = cy });
        try self.close();
    }

    pub fn polyline(self: *Outline, points: []const u8, closed: bool) !void {
        var s: Scanner = .{ .input = points };
        var first = true;
        while (true) {
            const x = s.number() orelse break;
            const y = s.number() orelse break;
            const p: Point = .{ .x = x, .y = y };
            if (first) try self.moveTo(p) else try self.lineTo(p);
            first = false;
        }
        if (closed) try self.close();
    }

    /// Append `d` path data. Per spec, parsing stops at the first error and
    /// everything before it is kept.
    pub fn path(self: *Outline, d: []const u8) !void {
        var s: Scanner = .{ .input = d };
        var command: u8 = 0;
        var first = true;
        // Reflected control points for the smooth commands.
        var last_cubic: ?Point = null;
        var last_quad: ?Point = null;

        while (!s.done()) {
            const ch = s.input[s.pos];
            if (std.ascii.isAlphabetic(ch)) {
                command = ch;
                s.pos += 1;
            } else if (command == 0 or command == 'z' or command == 'Z') {
                return;
            }
            // Path data must begin with a moveto.
            if (first and std.ascii.toLower(command) != 'm') return;
            first = false;

            const relative = std.ascii.isLower(command);
            const base: Point = if (relative) self.current else .{ .x = 0, .y = 0 };
            var cubic: ?Point = null;
            var quad: ?Point = null;

            switch (std.ascii.toLower(command)) {
                'm' => {
                    const p = readPoint(&s, base) orelse return;
                    try self.moveTo(p);
                    // Extra pairs are implicit linetos.
                    command = if (relative) 'l' else 'L';
                },
                'l' => try self.lineTo(readPoint(&s, base) orelse return),
                'h' => {
                    const x = s.number() orelse return;
                    try self.lineTo(.{ .x = x + base.x, .y = self.current.y });
                },
                'v' => {
                    const y = s.number() orelse return;
                    try self.lineTo(.{ .x = self.current.x, .y = y + base.y });
                },
                'c' => {
                    const c1 = readPoint(&s, base) orelse return;
                    const c2 = readPoint(&s, base) orelse return;
                    const end = readPoint(&s, base) orelse return;
                    try self.cubicTo(c1, c2, end);
                    cubic = c2;
                },
                's' => {
                    const c2 = readPoint(&s, base) orelse return;
                    const end = readPoint(&s, base) orelse return;
                    const c1 = reflect(last_cubic, self.current);
                    try self.cubicTo(c1, c2, end);
                    cubic = c2;
                },
                'q' => {
                    const c = readPoint(&s, base) orelse return;
                    const end = readPoint(&s, base) orelse return;
                    try self.quadraticTo(c, end);
                    quad = c;
                },
                't' => {
                    const end = readPoint(&s, base) orelse return;
                    const c = reflect(last_quad, self.current);
                    try self.quadraticTo(c, end);
                    quad = c;
                },
                'a' => {
                    const rx = s.number() orelse return;
                    const ry = s.number() orelse return;
                    const rotation = s.number() orelse return;
                    const large = s.flag() orelse return;
                    const sweep = s.flag() orelse return;
                    const end = readPoint(&s, base) orelse return;
                    try self.arcTo(rx, ry, rotation, large, sweep, end);
                },
                'z' => try self.close(),
                else => return,
            }
            last_cubic = cubic;
            last_quad = quad;
        }
    }

    pub fn length(self: *const Outline) f64 {
        var total: f64 = 0;
        for (self.subpaths.items) |subpath| {
            const points = subpath.points.items;
            for (points[1..], points[0 .. points.len - 1]) |b, a| total += distance(a, b);
        }
        return total;
    }

    pub fn pointAtLength(self: *const Outline, at: f64) ?Point {
        var remaining = @max(0, at);
        var last: ?Point = null;
        for (self.subpaths.items) |subpath| {
            const points = subpath.points.items;
            for (points[1..], points[0 .. points.len - 1]) |b, a| {
                const len = distance(a, b);
                if (remaining <= len and len > 0) {
                    const t = remaining / len;
                    return .{ .x = a.x + (b.x - a.x) * t, .y = a.y + (b.y - a.y) * t };
                }
                remaining -= len;
                last = b;
            }
        }
        return last;
    }

    pub fn bounds(self: *const Outline) Box {
        var result: Bounds = .{};
        for (self.subpaths.items) |subpath| {
            for (subpath.points.items) |p| result.add(p);
        }
        return result.toBox();
    }

    /// Fill containment; open subpaths are implicitly closed.
    pub fn contains(self: *const Outline, p: Point, even_odd: bool) bool {
        var winding: i32 = 0;
        var crossings: u32 = 0;
        for (self.subpaths.items) |subpath| {
            const points = subpath.points.items;
            for (points, 0..) |a, i| {
                const b = points[(i + 1) % points.len];
                if ((a.y <= p.y) == (b.y <= p.y)) continue;
                const x = a.x + (p.y - a.y) / (b.y - a.y) * (b.x - a.x);
                if (x <= p.x) continue;
                crossings += 1;
                winding += if (b.y > a.y) 1 else -1;
            }
        }
        return if (even_odd) crossings % 2 == 1 else winding != 0;
    }

    pub fn strokeContains(self: *const Outline, p: Point, width: f64) bool {
        const half = width / 2;
        if (half <= 0) return false;
        for (self.subpaths.items) |subpath| {
            const points = subpath.points.items;
            for (points[1..], points[0 .. points.len - 1]) |b, a| {
                const dx = b.x - a.x;
                const dy = b.y - a.y;
                const len2 = dx * dx + dy * dy;
                const t = if (len2 == 0) 0 else math.clamp(((p.x - a.x) * dx + (p.y - a.y) * dy) / len2, 0, 1);
                if (distance(p, .{ .x = a.x + t * dx, .y = a.y + t * dy }) <= half) return true;
            }
        }
        return false;
    }
};

fn readPoint(s: *Scanner, base: Point) ?Point {
    const x = s.number() orelse return null;
    const y = s.number() orelse return null;
    return .{ .x = base.x + x, .y = base.y + y };
}

fn reflect(control: ?Point, around: Point) Point {
    const c = control orelse return around;
    return .{ .x = 2 * around.x - c.x, .y = 2 * around.y - c.y };
}

fn distance(a: Point, b: Point) f64 {
    return math.hypot(b.x - a.x, b.y - a.y);
}

test "svg geometry: number grammar" {
    var s: Scanner = .{ .input = " 1.5.5-2,3e1 " };
    try std.testing.expectEqual(1.5, s.number().?);
    try std.testing.expectEqual(0.5, s.number().?);
    try std.testing.expectEqual(-2, s.number().?);
    try std.testing.expectEqual(30, s.number().?);
    try std.testing.expect(s.done());
}

test "svg geometry: path length, bounds and containment" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    var square: Outline = .{ .arena = arena.allocator() };
    try square.path("M0 0 h10 v10 H0 z");
    try std.testing.expectEqual(40, square.length());
    try std.testing.expectEqual(10, square.bounds().width);
    try std.testing.expect(square.contains(.{ .x = 5, .y = 5 }, false));
    try std.testing.expect(!square.contains(.{ .x = 15, .y = 5 }, false));
    try std.testing.expectEqual(5, square.pointAtLength(15).?.y);

    var circle: Outline = .{ .arena = arena.allocator() };
    try circle.ellipse(0, 0, 10, 10);
    try std.testing.expectApproxEqAbs(20 * math.pi, circle.length(), 0.05);
    try std.testing.expectApproxEqAbs(20, circle.bounds().height, 0.01);

    var broken: Outline = .{ .arena = arena.allocator() };
    try broken.path("M0 0 L10 0 L bogus");
    try std.testing.expectEqual(10, broken.length());
}

test "svg geometry: transform lists compose left to right" {
    const m = parseTransform("translate(10, 20) scale(2)");
    const p = m.apply(.{ .x = 1, .y = 1 });
    try std.testing.expectEqual(12, p.x);
    try std.testing.expectEqual(22, p.y);
}
