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
        pub const name = "WEBGL_blend_equation_advanced_coherent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const COLORBURN = bridge.property(null, .{ .template = true });
    pub const COLORDODGE = bridge.property(null, .{ .template = true });
    pub const DARKEN = bridge.property(null, .{ .template = true });
    pub const DIFFERENCE = bridge.property(null, .{ .template = true });
    pub const EXCLUSION = bridge.property(null, .{ .template = true });
    pub const HARDLIGHT = bridge.property(null, .{ .template = true });
    pub const HSL_COLOR = bridge.property(null, .{ .template = true });
    pub const HSL_HUE = bridge.property(null, .{ .template = true });
    pub const HSL_LUMINOSITY = bridge.property(null, .{ .template = true });
    pub const HSL_SATURATION = bridge.property(null, .{ .template = true });
    pub const LIGHTEN = bridge.property(null, .{ .template = true });
    pub const MULTIPLY = bridge.property(null, .{ .template = true });
    pub const OVERLAY = bridge.property(null, .{ .template = true });
    pub const SCREEN = bridge.property(null, .{ .template = true });
    pub const SOFTLIGHT = bridge.property(null, .{ .template = true });
};
