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
        pub const name = "CSS";
        pub const exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "animationWorklet" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "elementSources" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "highlights" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "layoutWorklet" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "paintWorklet" });
    pub const member_5 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cap" });
    pub const member_6 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "ch" });
    pub const member_7 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cm" });
    pub const member_8 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cqb" });
    pub const member_9 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cqh" });
    pub const member_10 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cqi" });
    pub const member_11 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cqmax" });
    pub const member_12 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cqmin" });
    pub const member_13 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cqw" });
    pub const member_14 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "deg" });
    pub const member_15 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dpcm" });
    pub const member_16 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dpi" });
    pub const member_17 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dppx" });
    pub const member_18 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dvb" });
    pub const member_19 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dvh" });
    pub const member_20 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dvi" });
    pub const member_21 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dvmax" });
    pub const member_22 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dvmin" });
    pub const member_23 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "dvw" });
    pub const member_24 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "em" });
    pub const member_25 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "escape" });
    pub const member_26 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "ex" });
    pub const member_27 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "fr" });
    pub const member_28 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "grad" });
    pub const member_29 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "Hz" });
    pub const member_30 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "ic" });
    pub const member_31 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "in" });
    pub const member_32 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "kHz" });
    pub const member_33 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lh" });
    pub const member_34 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lvb" });
    pub const member_35 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lvh" });
    pub const member_36 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lvi" });
    pub const member_37 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lvmax" });
    pub const member_38 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lvmin" });
    pub const member_39 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "lvw" });
    pub const member_40 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "mm" });
    pub const member_41 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "ms" });
    pub const member_42 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "number" });
    pub const member_43 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "parseCommaValueList" });
    pub const member_44 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "parseDeclaration" });
    pub const member_45 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "parseDeclarationList" });
    pub const member_46 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "parseRule" });
    pub const member_47 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "parseRuleList" });
    pub const member_48 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "parseStylesheet" });
    pub const member_49 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "parseValue" });
    pub const member_50 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "parseValueList" });
    pub const member_51 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "pc" });
    pub const member_52 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "percent" });
    pub const member_53 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "pt" });
    pub const member_54 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "px" });
    pub const member_55 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "Q" });
    pub const member_56 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "rad" });
    pub const member_57 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "rcap" });
    pub const member_58 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "rch" });
    pub const member_59 = bridge.function(Stub.noop, .{ .length = 1, .js_name = "registerProperty" });
    pub const member_60 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "rem" });
    pub const member_61 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "rex" });
    pub const member_62 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "ric" });
    pub const member_63 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "rlh" });
    pub const member_64 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "s" });
    pub const member_65 = bridge.function(Stub.returnFalse, .{ .length = 1, .js_name = "supports" });
    pub const member_66 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "svb" });
    pub const member_67 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "svh" });
    pub const member_68 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "svi" });
    pub const member_69 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "svmax" });
    pub const member_70 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "svmin" });
    pub const member_71 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "svw" });
    pub const member_72 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "turn" });
    pub const member_73 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "vb" });
    pub const member_74 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "vh" });
    pub const member_75 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "vi" });
    pub const member_76 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "vmax" });
    pub const member_77 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "vmin" });
    pub const member_78 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "vw" });
};
