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
        pub const name = "CSSPrimitiveValue";
        pub const exposure_contexts = &.{};
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getZero, null, .{ .js_name = "primitiveType" });
    pub const CSS_ATTR = bridge.property(null, .{ .template = true });
    pub const CSS_CM = bridge.property(null, .{ .template = true });
    pub const CSS_COUNTER = bridge.property(null, .{ .template = true });
    pub const CSS_DEG = bridge.property(null, .{ .template = true });
    pub const CSS_DIMENSION = bridge.property(null, .{ .template = true });
    pub const CSS_EMS = bridge.property(null, .{ .template = true });
    pub const CSS_EXS = bridge.property(null, .{ .template = true });
    pub const CSS_GRAD = bridge.property(null, .{ .template = true });
    pub const CSS_HZ = bridge.property(null, .{ .template = true });
    pub const CSS_IDENT = bridge.property(null, .{ .template = true });
    pub const CSS_IN = bridge.property(null, .{ .template = true });
    pub const CSS_KHZ = bridge.property(null, .{ .template = true });
    pub const CSS_MM = bridge.property(null, .{ .template = true });
    pub const CSS_MS = bridge.property(null, .{ .template = true });
    pub const CSS_NUMBER = bridge.property(null, .{ .template = true });
    pub const CSS_PC = bridge.property(null, .{ .template = true });
    pub const CSS_PERCENTAGE = bridge.property(null, .{ .template = true });
    pub const CSS_PT = bridge.property(null, .{ .template = true });
    pub const CSS_PX = bridge.property(null, .{ .template = true });
    pub const CSS_RAD = bridge.property(null, .{ .template = true });
    pub const CSS_RECT = bridge.property(null, .{ .template = true });
    pub const CSS_RGBCOLOR = bridge.property(null, .{ .template = true });
    pub const CSS_S = bridge.property(null, .{ .template = true });
    pub const CSS_STRING = bridge.property(null, .{ .template = true });
    pub const CSS_UNKNOWN = bridge.property(null, .{ .template = true });
    pub const CSS_URI = bridge.property(null, .{ .template = true });
    pub const member_27 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "raises" });
};
