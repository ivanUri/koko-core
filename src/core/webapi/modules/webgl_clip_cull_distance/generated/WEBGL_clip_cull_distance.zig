// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

const Stub = @This();

_frame: *Frame,

pub fn init(frame: *Frame) !*Stub {
    return frame._factory.create(Stub{ ._frame = frame });
}

fn getNull(_: *const Stub) ?bool {
    return null;
}
fn getNullStatic() ?bool {
    return null;
}
fn getFalse(_: *const Stub) bool {
    return false;
}
fn getFalseStatic() bool {
    return false;
}
fn getZero(_: *const Stub) f64 {
    return 0;
}
fn getZeroStatic() f64 {
    return 0;
}
fn getEmptyString(_: *const Stub) []const u8 {
    return "";
}
fn getEmptyStringStatic() []const u8 {
    return "";
}
fn getPromise(_: *const Stub, frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn getPromiseStatic(frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn setNull(_: *Stub, _: js.Value) void {}
fn setNullStatic(_: js.Value) void {}
fn noop(_: *const Stub) void {}
fn noopStatic() void {}
fn returnFalse(_: *const Stub) bool {
    return false;
}
fn returnFalseStatic() bool {
    return false;
}
fn returnZero(_: *const Stub) f64 {
    return 0;
}
fn returnZeroStatic() f64 {
    return 0;
}
fn returnEmptyString(_: *const Stub) []const u8 {
    return "";
}
fn returnEmptyStringStatic() []const u8 {
    return "";
}
fn resolvePromise(_: *const Stub, frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn resolvePromiseStatic(frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn returnUndefined(_: *const Stub, frame: *Frame) !js.Value {
    const local = frame.js.local.?;
    return .{ .local = local, .handle = local.isolate.initUndefined() };
}
fn returnUndefinedStatic(frame: *Frame) !js.Value {
    const local = frame.js.local.?;
    return .{ .local = local, .handle = local.isolate.initUndefined() };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Stub);
    pub const Meta = struct {
        pub const name = "WEBGL_clip_cull_distance";
        pub const exposure_contexts = &.{ "Window", "Worker" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const CLIP_DISTANCE0_WEBGL = bridge.property(0x3000, .{ .template = true });
    pub const CLIP_DISTANCE1_WEBGL = bridge.property(0x3001, .{ .template = true });
    pub const CLIP_DISTANCE2_WEBGL = bridge.property(0x3002, .{ .template = true });
    pub const CLIP_DISTANCE3_WEBGL = bridge.property(0x3003, .{ .template = true });
    pub const CLIP_DISTANCE4_WEBGL = bridge.property(0x3004, .{ .template = true });
    pub const CLIP_DISTANCE5_WEBGL = bridge.property(0x3005, .{ .template = true });
    pub const CLIP_DISTANCE6_WEBGL = bridge.property(0x3006, .{ .template = true });
    pub const CLIP_DISTANCE7_WEBGL = bridge.property(0x3007, .{ .template = true });
    pub const MAX_CLIP_DISTANCES_WEBGL = bridge.property(0x0D32, .{ .template = true });
    pub const MAX_COMBINED_CLIP_AND_CULL_DISTANCES_WEBGL = bridge.property(0x82FA, .{ .template = true });
    pub const MAX_CULL_DISTANCES_WEBGL = bridge.property(0x82F9, .{ .template = true });
};
