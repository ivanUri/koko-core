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
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "entityTransform" });
    pub const member_5 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "environmentMap" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "environmentMapReady" });
    pub const member_7 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "height" });
    pub const member_8 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "loop" });
    pub const member_9 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "poster" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "ready" });
    pub const member_11 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "src" });
    pub const member_12 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "stageMode" });
    pub const member_13 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "width" });
};
