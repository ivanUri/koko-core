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
        pub const name = "SVGTextPathElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "href" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "method" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "side" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "spacing" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "startOffset" });
    pub const TEXTPATH_METHODTYPE_ALIGN = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_METHODTYPE_STRETCH = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_METHODTYPE_UNKNOWN = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_SIDETYPE_LEFT = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_SIDETYPE_RIGHT = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_SIDETYPE_UNKNOWN = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_SPACINGTYPE_AUTO = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_SPACINGTYPE_EXACT = bridge.property(null, .{ .template = true });
    pub const TEXTPATH_SPACINGTYPE_UNKNOWN = bridge.property(null, .{ .template = true });
};
