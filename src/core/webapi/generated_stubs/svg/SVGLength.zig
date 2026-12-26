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
        pub const name = "SVGLength";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "unitType" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "value" });
    pub const member_2 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "valueAsString" });
    pub const member_3 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "valueInSpecifiedUnits" });
    pub const SVG_LENGTHTYPE_CM = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_EMS = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_EXS = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_IN = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_MM = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_NUMBER = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_PC = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_PERCENTAGE = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_PT = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_PX = bridge.property(null, .{ .template = true });
    pub const SVG_LENGTHTYPE_UNKNOWN = bridge.property(null, .{ .template = true });
    pub const member_15 = bridge.function(Stub.noop, .{ .noop = true, .length = 1, .js_name = "convertToSpecifiedUnits" });
    pub const member_16 = bridge.function(Stub.noop, .{ .noop = true, .length = 2, .js_name = "newValueSpecifiedUnits" });
};
