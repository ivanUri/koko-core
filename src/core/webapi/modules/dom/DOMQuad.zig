// https://drafts.fxtf.org/geometry/#DOMQuad

const std = @import("std");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const Page = @import("../../../browser/Page.zig");
const RC = @import("../../../../support/rc.zig").RC;

const DOMPoint = @import("DOMPoint.zig");
const DOMPointReadOnly = @import("DOMPointReadOnly.zig");
const DOMRect = @import("DOMRect.zig");

const Allocator = std.mem.Allocator;
const PointInit = DOMPointReadOnly.DOMPointInit;

const DOMQuad = @This();

_rc: RC(u8) = .{},
_arena: Allocator,
/// The quad holds one reference on each point.
_points: [4]*DOMPoint,

const RectInit = struct { x: f64 = 0, y: f64 = 0, width: f64 = 0, height: f64 = 0 };
const QuadInit = struct { p1: ?PointInit = null, p2: ?PointInit = null, p3: ?PointInit = null, p4: ?PointInit = null };

pub fn init(p1: ?PointInit, p2: ?PointInit, p3: ?PointInit, p4: ?PointInit, exec: *const Execution) !*DOMQuad {
    const page = exec.context.page;
    const inits = [4]PointInit{ p1 orelse .{}, p2 orelse .{}, p3 orelse .{}, p4 orelse .{} };

    const arena = try page.getArena(.tiny, "DOMQuad");
    errdefer page.releaseArena(arena);
    const self = try arena.create(DOMQuad);
    self.* = .{ ._arena = arena, ._points = undefined };

    var created: usize = 0;
    errdefer for (self._points[0..created]) |point| point._proto.releaseRef(page);
    for (inits) |point| {
        self._points[created] = try DOMPoint.create(point.x, point.y, point.z, point.w, page);
        created += 1;
    }
    return self;
}

pub fn fromRect(rect_: ?RectInit, exec: *const Execution) !*DOMQuad {
    const r = rect_ orelse RectInit{};
    return init(
        .{ .x = r.x, .y = r.y },
        .{ .x = r.x + r.width, .y = r.y },
        .{ .x = r.x + r.width, .y = r.y + r.height },
        .{ .x = r.x, .y = r.y + r.height },
        exec,
    );
}

pub fn fromQuad(other_: ?QuadInit, exec: *const Execution) !*DOMQuad {
    const other = other_ orelse QuadInit{};
    return init(other.p1, other.p2, other.p3, other.p4, exec);
}

pub fn deinit(self: *DOMQuad, page: *Page) void {
    for (self._points) |point| point._proto.releaseRef(page);
    page.releaseArena(self._arena);
}

pub fn acquireRef(self: *DOMQuad) void {
    self._rc.acquire();
}

pub fn releaseRef(self: *DOMQuad, page: *Page) void {
    self._rc.release(self, page);
}

fn getP1(self: *const DOMQuad) *DOMPoint {
    return self._points[0];
}
fn getP2(self: *const DOMQuad) *DOMPoint {
    return self._points[1];
}
fn getP3(self: *const DOMQuad) *DOMPoint {
    return self._points[2];
}
fn getP4(self: *const DOMQuad) *DOMPoint {
    return self._points[3];
}

const Bounds = struct { min: f64, max: f64 };

/// NaN in any coordinate makes both bounds NaN.
fn bounds(values: [4]f64) Bounds {
    var result: Bounds = .{ .min = values[0], .max = values[0] };
    for (values) |value| {
        if (std.math.isNan(value)) return .{ .min = value, .max = value };
        result.min = @min(result.min, value);
        result.max = @max(result.max, value);
    }
    return result;
}

pub fn getBounds(self: *const DOMQuad, exec: *const Execution) !*DOMRect {
    var xs: [4]f64 = undefined;
    var ys: [4]f64 = undefined;
    for (self._points, 0..) |point, i| {
        xs[i] = point.getX();
        ys[i] = point.getY();
    }
    const x = bounds(xs);
    const y = bounds(ys);
    return DOMRect.init(x.min, y.min, x.max - x.min, y.max - y.min, exec);
}

fn toJSON(self: *const DOMQuad) struct { p1: *DOMPoint, p2: *DOMPoint, p3: *DOMPoint, p4: *DOMPoint } {
    return .{ .p1 = self._points[0], .p2 = self._points[1], .p3 = self._points[2], .p4 = self._points[3] };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DOMQuad);
    pub const Meta = struct {
        pub const name = "DOMQuad";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = bridge.constructor(DOMQuad.init, .{});
    pub const p1 = bridge.accessor(getP1, null, .{});
    pub const p2 = bridge.accessor(getP2, null, .{});
    pub const p3 = bridge.accessor(getP3, null, .{});
    pub const p4 = bridge.accessor(getP4, null, .{});
    pub const fromRect = bridge.function(DOMQuad.fromRect, .{ .static = true });
    pub const fromQuad = bridge.function(DOMQuad.fromQuad, .{ .static = true });
    pub const getBounds = bridge.function(DOMQuad.getBounds, .{});
    pub const toJSON = bridge.function(DOMQuad.toJSON, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: DOM additions" {
    try testing.htmlRunner("dom_additions", .{});
}

test "DOMQuad: a point whose wrapper was collected twice is still owned by its quad" {
    const js_scope = @import("../../../js/js.zig").Local;
    defer testing.reset();
    const frame = try testing.pageTest("hi.html", .{});
    defer testing.test_session.removePage();
    const env = &testing.test_session.browser.env;

    const Run = struct {
        fn eval(target: anytype, source: []const u8) !bool {
            var scope: js_scope.Scope = undefined;
            target.js.localScope(&scope);
            defer scope.deinit();
            return (try scope.local.exec(source, null)).isTrue();
        }
    };

    try std.testing.expect(try Run.eval(frame, "window.quad = new DOMQuad(); true"));
    // Each read wraps the point again, and each collection drops that wrapper.
    for (0..3) |_| {
        try std.testing.expect(try Run.eval(frame, "quad.p1.x === 0"));
        env.lowMemoryNotification();
    }
    // A point freed too early hands its arena to the next one.
    try std.testing.expect(try Run.eval(frame, "window.other = new DOMPoint(99); quad.p1.x === 0 && quad.p1 !== other"));
}
