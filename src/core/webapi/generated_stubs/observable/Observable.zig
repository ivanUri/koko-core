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
        pub const name = "Observable";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 1 });
    pub const member_1 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "catch" });
    pub const member_2 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "drop" });
    pub const member_3 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "every" });
    pub const member_4 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "filter" });
    pub const member_5 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "finally" });
    pub const member_6 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "find" });
    pub const member_7 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "first" });
    pub const member_8 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "flatMap" });
    pub const member_9 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "forEach" });
    pub const member_10 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .static = true, .js_name = "from" });
    pub const member_11 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "inspect" });
    pub const member_12 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "last" });
    pub const member_13 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "map" });
    pub const member_14 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "reduce" });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "some" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "subscribe" });
    pub const member_17 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "switchMap" });
    pub const member_18 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "take" });
    pub const member_19 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "takeUntil" });
    pub const member_20 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "toArray" });
};
