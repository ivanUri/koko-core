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
        pub const name = "SVGFEConvolveMatrixElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "bias" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "divisor" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "edgeMode" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "height" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "in1" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "kernelMatrix" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "kernelUnitLengthX" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "kernelUnitLengthY" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "orderX" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "orderY" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "preserveAlpha" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "result" });
    pub const member_12 = bridge.accessor(Stub.getNull, null, .{ .js_name = "targetX" });
    pub const member_13 = bridge.accessor(Stub.getNull, null, .{ .js_name = "targetY" });
    pub const member_14 = bridge.accessor(Stub.getNull, null, .{ .js_name = "width" });
    pub const member_15 = bridge.accessor(Stub.getNull, null, .{ .js_name = "x" });
    pub const member_16 = bridge.accessor(Stub.getNull, null, .{ .js_name = "y" });
    pub const SVG_EDGEMODE_DUPLICATE = bridge.property(null, .{ .template = true });
    pub const SVG_EDGEMODE_NONE = bridge.property(null, .{ .template = true });
    pub const SVG_EDGEMODE_UNKNOWN = bridge.property(null, .{ .template = true });
    pub const SVG_EDGEMODE_WRAP = bridge.property(null, .{ .template = true });
};
