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
        pub const name = "XRFrame";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "body" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "detectedMeshes" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "detectedPlanes" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "predictedDisplayTime" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "session" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "trackedAnchors" });
    pub const member_6 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "createAnchor" });
    pub const member_7 = bridge.function(Stub.returnFalse, .{ .length = 2, .js_name = "fillJointRadii" });
    pub const member_8 = bridge.function(Stub.returnFalse, .{ .length = 3, .js_name = "fillPoses" });
    pub const member_9 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "getDepthInformation" });
    pub const member_10 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "getHitTestResults" });
    pub const member_11 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "getHitTestResultsForTransientInput" });
    pub const member_12 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "getJointPose" });
    pub const member_13 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "getLightEstimate" });
    pub const member_14 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "getPose" });
    pub const member_15 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "getViewerPose" });
};
