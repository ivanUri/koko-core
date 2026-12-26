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
        pub const name = "SVGTransform";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getZero, null, .{ .js_name = "angle" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "matrix" });
    pub const member_2 = bridge.accessor(Stub.getZero, null, .{ .js_name = "type" });
    pub const SVG_TRANSFORM_MATRIX = bridge.property(1, .{ .template = true });
    pub const SVG_TRANSFORM_ROTATE = bridge.property(4, .{ .template = true });
    pub const SVG_TRANSFORM_SCALE = bridge.property(3, .{ .template = true });
    pub const SVG_TRANSFORM_SKEWX = bridge.property(5, .{ .template = true });
    pub const SVG_TRANSFORM_SKEWY = bridge.property(6, .{ .template = true });
    pub const SVG_TRANSFORM_TRANSLATE = bridge.property(2, .{ .template = true });
    pub const SVG_TRANSFORM_UNKNOWN = bridge.property(0, .{ .template = true });
    pub const member_10 = bridge.function(Stub.noop, .{ .length = 0, .js_name = "setMatrix" });
    pub const member_11 = bridge.function(Stub.noop, .{ .length = 3, .js_name = "setRotate" });
    pub const member_12 = bridge.function(Stub.noop, .{ .length = 2, .js_name = "setScale" });
    pub const member_13 = bridge.function(Stub.noop, .{ .length = 1, .js_name = "setSkewX" });
    pub const member_14 = bridge.function(Stub.noop, .{ .length = 1, .js_name = "setSkewY" });
    pub const member_15 = bridge.function(Stub.noop, .{ .length = 2, .js_name = "setTranslate" });
};
