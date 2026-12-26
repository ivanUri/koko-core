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
        pub const name = "WEBGL_clip_cull_distance";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const CLIP_DISTANCE0_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE1_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE2_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE3_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE4_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE5_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE6_WEBGL = bridge.property(null, .{ .template = true });
    pub const CLIP_DISTANCE7_WEBGL = bridge.property(null, .{ .template = true });
    pub const MAX_CLIP_DISTANCES_WEBGL = bridge.property(null, .{ .template = true });
    pub const MAX_COMBINED_CLIP_AND_CULL_DISTANCES_WEBGL = bridge.property(null, .{ .template = true });
    pub const MAX_CULL_DISTANCES_WEBGL = bridge.property(null, .{ .template = true });
};
