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
        pub const name = "PerformanceScriptTiming";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "duration" });
    pub const member_1 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "entryType" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "executionStart" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "forcedLayoutDuration" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "forcedStyleAndLayoutDuration" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "forcedStyleDuration" });
    pub const member_6 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "invoker" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "invokerType" });
    pub const member_8 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "name" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "pauseDuration" });
    pub const member_10 = bridge.accessor(Stub.getZero, null, .{ .js_name = "sourceCharPosition" });
    pub const member_11 = bridge.accessor(Stub.getZero, null, .{ .js_name = "sourceColumn" });
    pub const member_12 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "sourceFunctionName" });
    pub const member_13 = bridge.accessor(Stub.getZero, null, .{ .js_name = "sourceLine" });
    pub const member_14 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "sourceURL" });
    pub const member_15 = bridge.accessor(Stub.getNull, null, .{ .js_name = "startTime" });
    pub const member_16 = bridge.accessor(Stub.getNull, null, .{ .js_name = "window" });
    pub const member_17 = bridge.accessor(Stub.getNull, null, .{ .js_name = "windowAttribution" });
    pub const member_18 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "toJSON" });
};
