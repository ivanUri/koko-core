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
        pub const name = "EditContext";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "characterBoundsRangeStart" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncharacterboundsupdate" });
    pub const member_2 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncompositionend" });
    pub const member_3 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncompositionstart" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontextformatupdate" });
    pub const member_5 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontextupdate" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "selectionEnd" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "selectionStart" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "text" });
    pub const member_10 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "attachedElements" });
    pub const member_11 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "characterBounds" });
    pub const member_12 = bridge.function(Stub.noop, .{ .noop = true, .length = 2, .js_name = "updateCharacterBounds" });
    pub const member_13 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "updateControlBounds" });
    pub const member_14 = bridge.function(Stub.noop, .{ .noop = true, .length = 2, .js_name = "updateSelection" });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "updateSelectionBounds" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 3, .js_name = "updateText" });
};
