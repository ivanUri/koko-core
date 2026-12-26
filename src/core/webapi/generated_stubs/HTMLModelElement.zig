// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../js/js.zig");
const Frame = @import("../../browser/Frame.zig");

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
        pub const name = "HTMLModelElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "autoplay" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "boundingBoxCenter" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "boundingBoxExtents" });
    pub const member_3 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "crossOrigin" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "currentTime" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "duration" });
    pub const member_6 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "entityTransform" });
    pub const member_7 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "environmentMap" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "environmentMapReady" });
    pub const member_9 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "environmentMapRotation" });
    pub const member_10 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "height" });
    pub const member_11 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "loop" });
    pub const member_12 = bridge.accessor(Stub.getNull, null, .{ .js_name = "paused" });
    pub const member_13 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "playbackRate" });
    pub const member_14 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "poster" });
    pub const member_15 = bridge.accessor(Stub.getNull, null, .{ .js_name = "ready" });
    pub const member_16 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "src" });
    pub const member_17 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "stageMode" });
    pub const member_18 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "surfaceColor" });
    pub const member_19 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "width" });
    pub const member_20 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "pause" });
    pub const member_21 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "play" });
};
