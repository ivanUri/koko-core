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
        pub const name = "PerformanceResourceTiming";
        pub const exposure_contexts = &.{ "Window", "Worker" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "connectEnd" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "connectStart" });
    pub const member_2 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "contentEncoding" });
    pub const member_3 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "contentType" });
    pub const member_4 = bridge.accessor(Stub.getZero, null, .{ .js_name = "decodedBodySize" });
    pub const member_5 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "deliveryType" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "domainLookupEnd" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "domainLookupStart" });
    pub const member_8 = bridge.accessor(Stub.getZero, null, .{ .js_name = "encodedBodySize" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "fetchStart" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "finalResponseHeadersStart" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "firstInterimResponseStart" });
    pub const member_12 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "initiatorType" });
    pub const member_13 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "nextHopProtocol" });
    pub const member_14 = bridge.accessor(Stub.getNull, null, .{ .js_name = "redirectEnd" });
    pub const member_15 = bridge.accessor(Stub.getNull, null, .{ .js_name = "redirectStart" });
    pub const member_16 = bridge.accessor(Stub.getNull, null, .{ .js_name = "renderBlockingStatus" });
    pub const member_17 = bridge.accessor(Stub.getNull, null, .{ .js_name = "requestStart" });
    pub const member_18 = bridge.accessor(Stub.getNull, null, .{ .js_name = "responseEnd" });
    pub const member_19 = bridge.accessor(Stub.getNull, null, .{ .js_name = "responseStart" });
    pub const member_20 = bridge.accessor(Stub.getZero, null, .{ .js_name = "responseStatus" });
    pub const member_21 = bridge.accessor(Stub.getNull, null, .{ .js_name = "secureConnectionStart" });
    pub const member_22 = bridge.accessor(Stub.getNull, null, .{ .js_name = "serverTiming" });
    pub const member_23 = bridge.accessor(Stub.getZero, null, .{ .js_name = "transferSize" });
    pub const member_24 = bridge.accessor(Stub.getNull, null, .{ .js_name = "workerCacheLookupStart" });
    pub const member_25 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "workerFinalRouterSource" });
    pub const member_26 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "workerMatchedRouterSource" });
    pub const member_27 = bridge.accessor(Stub.getNull, null, .{ .js_name = "workerRouterEvaluationStart" });
    pub const member_28 = bridge.accessor(Stub.getNull, null, .{ .js_name = "workerStart" });
    pub const member_29 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "toJSON" });
};
