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
        pub const name = "SVGAnimationElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onbegin" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onend" });
    pub const member_2 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onrepeat" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "requiredExtensions" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "systemLanguage" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "targetElement" });
    pub const member_6 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "beginElement" });
    pub const member_7 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "beginElementAt" });
    pub const member_8 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "endElement" });
    pub const member_9 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "endElementAt" });
    pub const member_10 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getCurrentTime" });
    pub const member_11 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getSimpleDuration" });
    pub const member_12 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getStartTime" });
};
