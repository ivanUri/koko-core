// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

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
fn setNull(_: *Stub, _: js.Value) void {}
fn setNullStatic(_: js.Value) void {}
fn noop() void {}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Stub);
    pub const Meta = struct {
        pub const name = "MediaStreamTrack";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "contentHint" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "enabled" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "id" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "isolated" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "kind" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "label" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "muted" });
    pub const member_7 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncapturehandlechange" });
    pub const member_8 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onconfigurationchange" });
    pub const member_9 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onended" });
    pub const member_10 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onisolationchange" });
    pub const member_11 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmute" });
    pub const member_12 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onunmute" });
    pub const member_13 = bridge.accessor(Stub.getNull, null, .{ .js_name = "readyState" });
    pub const member_14 = bridge.accessor(Stub.getNull, null, .{ .js_name = "stats" });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "applyConstraints" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "clone" });
    pub const member_17 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getCapabilities" });
    pub const member_18 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getCaptureHandle" });
    pub const member_19 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getConstraints" });
    pub const member_20 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getSettings" });
    pub const member_21 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getSupportedCaptureActions" });
    pub const member_22 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "sendCaptureAction" });
    pub const member_23 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "stop" });
};
