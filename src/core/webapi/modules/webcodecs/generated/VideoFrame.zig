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
        pub const name = "VideoFrame";
        pub const exposure_contexts = &.{ "DedicatedWorker", "Window" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 1 });
    pub const member_0 = bridge.accessor(Stub.getZero, null, .{ .js_name = "codedHeight" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "codedRect" });
    pub const member_2 = bridge.accessor(Stub.getZero, null, .{ .js_name = "codedWidth" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "colorSpace" });
    pub const member_4 = bridge.accessor(Stub.getZero, null, .{ .js_name = "displayHeight" });
    pub const member_5 = bridge.accessor(Stub.getZero, null, .{ .js_name = "displayWidth" });
    pub const member_6 = bridge.accessor(Stub.getZero, null, .{ .js_name = "duration" });
    pub const member_7 = bridge.accessor(Stub.getFalse, null, .{ .js_name = "flip" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "format" });
    pub const member_9 = bridge.accessor(Stub.getZero, null, .{ .js_name = "rotation" });
    pub const member_10 = bridge.accessor(Stub.getZero, null, .{ .js_name = "timestamp" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "visibleRect" });
    pub const member_13 = bridge.function(Stub.returnZero, .{ .length = 0, .js_name = "allocationSize" });
    pub const member_14 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "clone" });
    pub const member_15 = bridge.function(Stub.noop, .{ .length = 0, .js_name = "close" });
    pub const member_16 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "copyTo" });
    pub const member_17 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "metadata" });
};
