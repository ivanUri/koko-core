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
        pub const name = "PaymentRequest";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 2 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "id" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpaymentmethodchange" });
    pub const member_2 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onshippingaddresschange" });
    pub const member_3 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onshippingoptionchange" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "shippingAddress" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "shippingOption" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "shippingType" });
    pub const member_8 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "abort" });
    pub const member_9 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "canMakePayment" });
    pub const member_10 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .static = true, .js_name = "getSecurePaymentConfirmationCapabilities" });
    pub const member_11 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .static = true, .js_name = "securePaymentConfirmationAvailability" });
    pub const member_12 = bridge.function(Stub.noop, .{ .noop = true, .length = 0, .js_name = "show" });
};
