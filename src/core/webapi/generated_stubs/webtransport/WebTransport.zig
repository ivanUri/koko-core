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
        pub const name = "WebTransport";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 1 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "anticipatedConcurrentIncomingBidirectionalStreams" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "anticipatedConcurrentIncomingUnidirectionalStreams" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "closed" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "congestionControl" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "datagrams" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "draining" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "incomingBidirectionalStreams" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "incomingUnidirectionalStreams" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "protocol" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "ready" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "reliability" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "responseHeaders" });
    pub const member_12 = bridge.accessor(Stub.getNullStatic, null, .{ .static = true, .js_name = "supportsReliableOnly" });
    pub const member_14 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "close" });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "createBidirectionalStream" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "createSendGroup" });
    pub const member_17 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "createUnidirectionalStream" });
    pub const member_18 = bridge.function(Stub.noop, .{ .noop = true, .length = 3, .js_name = "exportKeyingMaterial" });
    pub const member_19 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "getStats" });
};
