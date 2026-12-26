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
        pub const name = "LanguageModel";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "contextUsage" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "contextWindow" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "inputQuota" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "inputUsage" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncontextoverflow" });
    pub const member_5 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onquotaoverflow" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "samplingMode" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "temperature" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "thinkingEffort" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "topK" });
    pub const member_10 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "append" });
    pub const member_11 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .static = true, .js_name = "availability" });
    pub const member_12 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "clone" });
    pub const member_13 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .static = true, .js_name = "create" });
    pub const member_14 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "destroy" });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "measureContextUsage" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "measureInputUsage" });
    pub const member_17 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .static = true, .js_name = "params" });
    pub const member_18 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "prompt" });
    pub const member_19 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "promptStreaming" });
};
