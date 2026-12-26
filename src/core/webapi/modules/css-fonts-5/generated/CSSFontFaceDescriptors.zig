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
        pub const name = "CSSFontFaceDescriptors";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ascent-override" });
    pub const member_1 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ascentOverride" });
    pub const member_2 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "descent-override" });
    pub const member_3 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "descentOverride" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-display" });
    pub const member_5 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-family" });
    pub const member_6 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-feature-settings" });
    pub const member_7 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-language-override" });
    pub const member_8 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-named-instance" });
    pub const member_9 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-size" });
    pub const member_10 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-stretch" });
    pub const member_11 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-style" });
    pub const member_12 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-variation-settings" });
    pub const member_13 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-weight" });
    pub const member_14 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "font-width" });
    pub const member_15 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontDisplay" });
    pub const member_16 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontFamily" });
    pub const member_17 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontFeatureSettings" });
    pub const member_18 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontLanguageOverride" });
    pub const member_19 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontNamedInstance" });
    pub const member_20 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontSize" });
    pub const member_21 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontStretch" });
    pub const member_22 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontStyle" });
    pub const member_23 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontVariationSettings" });
    pub const member_24 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontWeight" });
    pub const member_25 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "fontWidth" });
    pub const member_26 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "line-gap-override" });
    pub const member_27 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "lineGapOverride" });
    pub const member_28 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "size-adjust" });
    pub const member_29 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "sizeAdjust" });
    pub const member_30 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "src" });
    pub const member_31 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "subscript-position-override" });
    pub const member_32 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "subscript-size-override" });
    pub const member_33 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "subscriptPositionOverride" });
    pub const member_34 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "subscriptSizeOverride" });
    pub const member_35 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "superscript-position-override" });
    pub const member_36 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "superscript-size-override" });
    pub const member_37 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "superscriptPositionOverride" });
    pub const member_38 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "superscriptSizeOverride" });
    pub const member_39 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "unicode-range" });
    pub const member_40 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "unicodeRange" });
};
