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
        pub const name = "SVGFEBlendElement";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "height" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "in1" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "in2" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "mode" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "result" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "width" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "x" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "y" });
    pub const SVG_FEBLEND_MODE_COLOR = bridge.property(15, .{ .template = true });
    pub const SVG_FEBLEND_MODE_COLOR_BURN = bridge.property(8, .{ .template = true });
    pub const SVG_FEBLEND_MODE_COLOR_DODGE = bridge.property(7, .{ .template = true });
    pub const SVG_FEBLEND_MODE_DARKEN = bridge.property(4, .{ .template = true });
    pub const SVG_FEBLEND_MODE_DIFFERENCE = bridge.property(11, .{ .template = true });
    pub const SVG_FEBLEND_MODE_EXCLUSION = bridge.property(12, .{ .template = true });
    pub const SVG_FEBLEND_MODE_HARD_LIGHT = bridge.property(9, .{ .template = true });
    pub const SVG_FEBLEND_MODE_HUE = bridge.property(13, .{ .template = true });
    pub const SVG_FEBLEND_MODE_LIGHTEN = bridge.property(5, .{ .template = true });
    pub const SVG_FEBLEND_MODE_LUMINOSITY = bridge.property(16, .{ .template = true });
    pub const SVG_FEBLEND_MODE_MULTIPLY = bridge.property(2, .{ .template = true });
    pub const SVG_FEBLEND_MODE_NORMAL = bridge.property(1, .{ .template = true });
    pub const SVG_FEBLEND_MODE_OVERLAY = bridge.property(6, .{ .template = true });
    pub const SVG_FEBLEND_MODE_SATURATION = bridge.property(14, .{ .template = true });
    pub const SVG_FEBLEND_MODE_SCREEN = bridge.property(3, .{ .template = true });
    pub const SVG_FEBLEND_MODE_SOFT_LIGHT = bridge.property(10, .{ .template = true });
    pub const SVG_FEBLEND_MODE_UNKNOWN = bridge.property(0, .{ .template = true });
};
