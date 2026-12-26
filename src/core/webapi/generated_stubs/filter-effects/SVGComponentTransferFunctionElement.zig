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
        pub const name = "SVGComponentTransferFunctionElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "amplitude" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "exponent" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "intercept" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "offset" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "slope" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "tableValues" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "type" });
    pub const SVG_FECOMPONENTTRANSFER_TYPE_DISCRETE = bridge.property(null, .{ .template = true });
    pub const SVG_FECOMPONENTTRANSFER_TYPE_GAMMA = bridge.property(null, .{ .template = true });
    pub const SVG_FECOMPONENTTRANSFER_TYPE_IDENTITY = bridge.property(null, .{ .template = true });
    pub const SVG_FECOMPONENTTRANSFER_TYPE_LINEAR = bridge.property(null, .{ .template = true });
    pub const SVG_FECOMPONENTTRANSFER_TYPE_TABLE = bridge.property(null, .{ .template = true });
    pub const SVG_FECOMPONENTTRANSFER_TYPE_UNKNOWN = bridge.property(null, .{ .template = true });
};
