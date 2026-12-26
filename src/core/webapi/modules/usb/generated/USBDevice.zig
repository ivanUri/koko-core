// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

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
fn getFalse(_: *const Stub) bool {
    return false;
}
fn getFalseStatic() bool {
    return false;
}
fn getZero(_: *const Stub) f64 {
    return 0;
}
fn getZeroStatic() f64 {
    return 0;
}
fn getEmptyString(_: *const Stub) []const u8 {
    return "";
}
fn getEmptyStringStatic() []const u8 {
    return "";
}
fn getPromise(_: *const Stub, frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn getPromiseStatic(frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn setNull(_: *Stub, _: js.Value) void {}
fn setNullStatic(_: js.Value) void {}
fn noop(_: *const Stub) void {}
fn noopStatic() void {}
fn returnFalse(_: *const Stub) bool {
    return false;
}
fn returnFalseStatic() bool {
    return false;
}
fn returnZero(_: *const Stub) f64 {
    return 0;
}
fn returnZeroStatic() f64 {
    return 0;
}
fn returnEmptyString(_: *const Stub) []const u8 {
    return "";
}
fn returnEmptyStringStatic() []const u8 {
    return "";
}
fn resolvePromise(_: *const Stub, frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn resolvePromiseStatic(frame: *Frame) !js.Promise {
    return frame.js.local.?.resolvePromise(.{});
}
fn returnUndefined(_: *const Stub, frame: *Frame) !js.Value {
    const local = frame.js.local.?;
    return .{ .local = local, .handle = local.isolate.initUndefined() };
}
fn returnUndefinedStatic(frame: *Frame) !js.Value {
    const local = frame.js.local.?;
    return .{ .local = local, .handle = local.isolate.initUndefined() };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Stub);
    pub const Meta = struct {
        pub const name = "USBDevice";
        pub const exposure_contexts = &.{ "Window", "Worker" };
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "configuration" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "configurations" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "deviceClass" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "deviceProtocol" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "deviceSubclass" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "deviceVersionMajor" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "deviceVersionMinor" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "deviceVersionSubminor" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "manufacturerName" });
    pub const member_9 = bridge.accessor(Stub.getFalse, null, .{ .js_name = "opened" });
    pub const member_10 = bridge.accessor(Stub.getZero, null, .{ .js_name = "productId" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "productName" });
    pub const member_12 = bridge.accessor(Stub.getNull, null, .{ .js_name = "serialNumber" });
    pub const member_13 = bridge.accessor(Stub.getNull, null, .{ .js_name = "usbVersionMajor" });
    pub const member_14 = bridge.accessor(Stub.getNull, null, .{ .js_name = "usbVersionMinor" });
    pub const member_15 = bridge.accessor(Stub.getNull, null, .{ .js_name = "usbVersionSubminor" });
    pub const member_16 = bridge.accessor(Stub.getZero, null, .{ .js_name = "vendorId" });
    pub const member_17 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "claimInterface" });
    pub const member_18 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "clearHalt" });
    pub const member_19 = bridge.function(Stub.resolvePromise, .{ .length = 0, .js_name = "close" });
    pub const member_20 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "controlTransferIn" });
    pub const member_21 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "controlTransferOut" });
    pub const member_22 = bridge.function(Stub.resolvePromise, .{ .length = 0, .js_name = "forget" });
    pub const member_23 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "isochronousTransferIn" });
    pub const member_24 = bridge.function(Stub.resolvePromise, .{ .length = 3, .js_name = "isochronousTransferOut" });
    pub const member_25 = bridge.function(Stub.resolvePromise, .{ .length = 0, .js_name = "open" });
    pub const member_26 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "releaseInterface" });
    pub const member_27 = bridge.function(Stub.resolvePromise, .{ .length = 0, .js_name = "reset" });
    pub const member_28 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "selectAlternateInterface" });
    pub const member_29 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "selectConfiguration" });
    pub const member_30 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "transferIn" });
    pub const member_31 = bridge.function(Stub.resolvePromise, .{ .length = 2, .js_name = "transferOut" });
};
