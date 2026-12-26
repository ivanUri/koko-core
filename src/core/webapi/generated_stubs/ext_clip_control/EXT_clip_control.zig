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
        pub const name = "EXT_clip_control";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const CLIP_DEPTH_MODE_EXT = bridge.property(null, .{ .template = true });
    pub const CLIP_ORIGIN_EXT = bridge.property(null, .{ .template = true });
    pub const LOWER_LEFT_EXT = bridge.property(null, .{ .template = true });
    pub const NEGATIVE_ONE_TO_ONE_EXT = bridge.property(null, .{ .template = true });
    pub const UPPER_LEFT_EXT = bridge.property(null, .{ .template = true });
    pub const ZERO_TO_ONE_EXT = bridge.property(null, .{ .template = true });
    pub const member_6 = bridge.function(Stub.noop, .{ .noop = true, .length = 2, .js_name = "clipControlEXT" });
};
