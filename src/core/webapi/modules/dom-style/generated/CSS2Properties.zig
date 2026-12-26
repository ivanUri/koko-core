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
        pub const name = "CSS2Properties";
        pub const exposure_contexts = &.{};
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "azimuth" });
    pub const member_1 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "background" });
    pub const member_2 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "backgroundAttachment" });
    pub const member_3 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "backgroundColor" });
    pub const member_4 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "backgroundImage" });
    pub const member_5 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "backgroundPosition" });
    pub const member_6 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "backgroundRepeat" });
    pub const member_7 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "border" });
    pub const member_8 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderBottom" });
    pub const member_9 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderBottomColor" });
    pub const member_10 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderBottomStyle" });
    pub const member_11 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderBottomWidth" });
    pub const member_12 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderCollapse" });
    pub const member_13 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderColor" });
    pub const member_14 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderLeft" });
    pub const member_15 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderLeftColor" });
    pub const member_16 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderLeftStyle" });
    pub const member_17 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderLeftWidth" });
    pub const member_18 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderRight" });
    pub const member_19 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderRightColor" });
    pub const member_20 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderRightStyle" });
    pub const member_21 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderRightWidth" });
    pub const member_22 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderSpacing" });
    pub const member_23 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderStyle" });
    pub const member_24 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderTop" });
    pub const member_25 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderTopColor" });
    pub const member_26 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderTopStyle" });
    pub const member_27 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderTopWidth" });
    pub const member_28 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "borderWidth" });
    pub const member_29 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "bottom" });
    pub const member_30 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "captionSide" });
    pub const member_31 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "clear" });
    pub const member_32 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "clip" });
    pub const member_33 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "color" });
    pub const member_34 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "content" });
    pub const member_35 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "counterIncrement" });
    pub const member_36 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "counterReset" });
    pub const member_37 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "cssFloat" });
    pub const member_38 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "cue" });
    pub const member_39 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "cueAfter" });
    pub const member_40 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "cueBefore" });
    pub const member_41 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "cursor" });
    pub const member_42 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "direction" });
    pub const member_43 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "display" });
    pub const member_44 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "elevation" });
    pub const member_45 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "emptyCells" });
    pub const member_46 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "font" });
    pub const member_47 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontFamily" });
    pub const member_48 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontSize" });
    pub const member_49 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontSizeAdjust" });
    pub const member_50 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontStretch" });
    pub const member_51 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontStyle" });
    pub const member_52 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontVariant" });
    pub const member_53 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "fontWeight" });
    pub const member_54 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "height" });
    pub const member_55 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "left" });
    pub const member_56 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "letterSpacing" });
    pub const member_57 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "lineHeight" });
    pub const member_58 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "listStyle" });
    pub const member_59 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "listStyleImage" });
    pub const member_60 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "listStylePosition" });
    pub const member_61 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "listStyleType" });
    pub const member_62 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin" });
    pub const member_63 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginBottom" });
    pub const member_64 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginLeft" });
    pub const member_65 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginRight" });
    pub const member_66 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginTop" });
    pub const member_67 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "markerOffset" });
    pub const member_68 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marks" });
    pub const member_69 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "maxHeight" });
    pub const member_70 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "maxWidth" });
    pub const member_71 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "minHeight" });
    pub const member_72 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "minWidth" });
    pub const member_73 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "orphans" });
    pub const member_74 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "outline" });
    pub const member_75 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "outlineColor" });
    pub const member_76 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "outlineStyle" });
    pub const member_77 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "outlineWidth" });
    pub const member_78 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "overflow" });
    pub const member_79 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "padding" });
    pub const member_80 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "paddingBottom" });
    pub const member_81 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "paddingLeft" });
    pub const member_82 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "paddingRight" });
    pub const member_83 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "paddingTop" });
    pub const member_84 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "page" });
    pub const member_85 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pageBreakAfter" });
    pub const member_86 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pageBreakBefore" });
    pub const member_87 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pageBreakInside" });
    pub const member_88 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pause" });
    pub const member_89 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pauseAfter" });
    pub const member_90 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pauseBefore" });
    pub const member_91 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pitch" });
    pub const member_92 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "pitchRange" });
    pub const member_93 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "playDuring" });
    pub const member_94 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "position" });
    pub const member_95 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "quotes" });
    pub const member_96 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "richness" });
    pub const member_97 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "right" });
    pub const member_98 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "size" });
    pub const member_99 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "speak" });
    pub const member_100 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "speakHeader" });
    pub const member_101 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "speakNumeral" });
    pub const member_102 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "speakPunctuation" });
    pub const member_103 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "speechRate" });
    pub const member_104 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "stress" });
    pub const member_105 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "tableLayout" });
    pub const member_106 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "textAlign" });
    pub const member_107 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "textDecoration" });
    pub const member_108 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "textIndent" });
    pub const member_109 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "textShadow" });
    pub const member_110 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "textTransform" });
    pub const member_111 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "top" });
    pub const member_112 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "unicodeBidi" });
    pub const member_113 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "verticalAlign" });
    pub const member_114 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "visibility" });
    pub const member_115 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "voiceFamily" });
    pub const member_116 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "volume" });
    pub const member_117 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "whiteSpace" });
    pub const member_118 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "widows" });
    pub const member_119 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "width" });
    pub const member_120 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "wordSpacing" });
    pub const member_121 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "zIndex" });
};
