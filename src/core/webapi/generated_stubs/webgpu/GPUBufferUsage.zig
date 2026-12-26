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
        pub const name = "GPUBufferUsage";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const COPY_DST = bridge.property(null, .{ .template = true });
    pub const COPY_SRC = bridge.property(null, .{ .template = true });
    pub const INDEX = bridge.property(null, .{ .template = true });
    pub const INDIRECT = bridge.property(null, .{ .template = true });
    pub const MAP_READ = bridge.property(null, .{ .template = true });
    pub const MAP_WRITE = bridge.property(null, .{ .template = true });
    pub const QUERY_RESOLVE = bridge.property(null, .{ .template = true });
    pub const STORAGE = bridge.property(null, .{ .template = true });
    pub const UNIFORM = bridge.property(null, .{ .template = true });
    pub const VERTEX = bridge.property(null, .{ .template = true });
};
