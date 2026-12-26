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
        pub const name = "SVGFETurbulenceElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "baseFrequencyX" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "baseFrequencyY" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "height" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "numOctaves" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "result" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "seed" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "stitchTiles" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "type" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "width" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "x" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "y" });
    pub const SVG_STITCHTYPE_NOSTITCH = bridge.property(null, .{ .template = true });
    pub const SVG_STITCHTYPE_STITCH = bridge.property(null, .{ .template = true });
    pub const SVG_STITCHTYPE_UNKNOWN = bridge.property(null, .{ .template = true });
    pub const SVG_TURBULENCE_TYPE_FRACTALNOISE = bridge.property(null, .{ .template = true });
    pub const SVG_TURBULENCE_TYPE_TURBULENCE = bridge.property(null, .{ .template = true });
    pub const SVG_TURBULENCE_TYPE_UNKNOWN = bridge.property(null, .{ .template = true });
};
