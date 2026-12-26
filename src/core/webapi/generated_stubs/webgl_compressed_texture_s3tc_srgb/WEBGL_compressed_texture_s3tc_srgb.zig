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
        pub const name = "WEBGL_compressed_texture_s3tc_srgb";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT = bridge.property(null, .{ .template = true });
    pub const COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT = bridge.property(null, .{ .template = true });
    pub const COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT = bridge.property(null, .{ .template = true });
    pub const COMPRESSED_SRGB_S3TC_DXT1_EXT = bridge.property(null, .{ .template = true });
};
