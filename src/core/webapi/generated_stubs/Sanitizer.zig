// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../js/js.zig");
const Frame = @import("../../browser/Frame.zig");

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
        pub const name = "Sanitizer";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_1 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "allowAttribute" });
    pub const member_2 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "allowElement" });
    pub const member_3 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "allowProcessingInstruction" });
    pub const member_4 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "get" });
    pub const member_5 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "removeAttribute" });
    pub const member_6 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "removeElement" });
    pub const member_7 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "removeProcessingInstruction" });
    pub const member_8 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "removeUnsafe" });
    pub const member_9 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "replaceElementWithChildren" });
    pub const member_10 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "setComments" });
    pub const member_11 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "setDataAttributes" });
    pub const member_12 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "setJavascriptURLs" });
};
