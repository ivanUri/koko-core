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
        pub const name = "PannerNode";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 1 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "coneInnerAngle" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "coneOuterAngle" });
    pub const member_2 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "coneOuterGain" });
    pub const member_3 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "distanceModel" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "maxDistance" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "orientationX" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "orientationY" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "orientationZ" });
    pub const member_8 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "panningModel" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "positionX" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "positionY" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "positionZ" });
    pub const member_12 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "refDistance" });
    pub const member_13 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "rolloffFactor" });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 3, .js_name = "setOrientation" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 3, .js_name = "setPosition" });
};
