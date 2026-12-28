// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../../../js/js.zig");
const Execution = js.Execution;

const Stub = @This();

_exec: *const Execution,

pub fn init(exec: *const Execution) !*Stub {
    return exec._factory.create(Stub{ ._exec = exec });
}

fn getNull(_: *const Stub) ?bool { return null; }
fn getNullStatic() ?bool { return null; }
fn getFalse(_: *const Stub) bool { return false; }
fn getFalseStatic() bool { return false; }
fn getZero(_: *const Stub) f64 { return 0; }
fn getZeroStatic() f64 { return 0; }
fn getEmptyString(_: *const Stub) []const u8 { return ""; }
fn getEmptyStringStatic() []const u8 { return ""; }
fn getObject(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }
fn getObjectStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }
fn getSequence(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }
fn getSequenceStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }
fn indexedGet(_: *const Stub, _: u32, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn indexedSet(_: *Stub, _: u32, _: js.Value, _: *const Execution) bool { return false; }
fn indexedDelete(_: *Stub, _: u32, _: *const Execution) !bool { return false; }
fn namedGet(_: *const Stub, _: []const u8, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn namedSet(_: *Stub, _: []const u8, _: js.Value, _: *const Execution) bool { return false; }
fn namedDelete(_: *Stub, _: []const u8, _: *const Execution) !bool { return false; }
fn getCollectionSize(_: *const Stub) u32 { return 0; }
fn emptyCollectionIterator(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.exec("({ next() { return { done: true, value: undefined }; }, [Symbol.iterator]() { return this; } })", "generated-empty-collection-iterator"); }
fn emptyCollectionIteratorStatic(exec: *const Execution) !js.Value { return exec.context.local.?.exec("({ next() { return { done: true, value: undefined }; }, [Symbol.iterator]() { return this; } })", "generated-empty-collection-iterator-static"); }
fn collectionHas(_: *const Stub, _: js.Value) bool { return false; }
fn collectionDelete(_: *const Stub, _: js.Value) bool { return false; }
fn collectionClear(_: *const Stub) void {}
fn collectionForEach(_: *const Stub, _: js.Value, _: js.Value) void {}
fn collectionGet(_: *const Stub, _: js.Value, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn collectionAdd(_: *const Stub, _: js.Value, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }
fn collectionSet(_: *const Stub, _: js.Value, _: js.Value, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }
fn getPromise(_: *const Stub, exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }
fn getPromiseStatic(exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }
fn setNull(_: *Stub, _: js.Value) void {}
fn setNullStatic(_: js.Value) void {}
fn noop(_: *const Stub) void {}
fn noopStatic() void {}
fn returnFalse(_: *const Stub) bool { return false; }
fn returnFalseStatic() bool { return false; }
fn returnZero(_: *const Stub) f64 { return 0; }
fn returnZeroStatic() f64 { return 0; }
fn returnEmptyString(_: *const Stub) []const u8 { return ""; }
fn returnEmptyStringStatic() []const u8 { return ""; }
fn returnObject(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }
fn returnObjectStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }
fn returnSequence(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }
fn returnSequenceStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }
fn resolvePromise(_: *const Stub, exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }
fn resolvePromiseStatic(exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }
fn returnUndefined(_: *const Stub, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn returnUndefinedStatic(exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }

pub const JsApi = struct {
    pub const bridge = js.Bridge(Stub);
    pub const Meta = struct {
        pub const name = "MathMLElement";
        pub const exposure_contexts = &.{ "Window" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "attributeStyleMap" });
    pub const member_1 = bridge.accessor(Stub.getFalse, Stub.setNull, .{ .js_name = "autofocus" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "dataset" });
    pub const member_3 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "nonce" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onabort" });
    pub const member_5 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onanimationcancel" });
    pub const member_6 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onanimationend" });
    pub const member_7 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onanimationiteration" });
    pub const member_8 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onanimationstart" });
    pub const member_9 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onauxclick" });
    pub const member_10 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onbeforeinput" });
    pub const member_11 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onbeforematch" });
    pub const member_12 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onbeforetoggle" });
    pub const member_13 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onbeforexrselect" });
    pub const member_14 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onblur" });
    pub const member_15 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncancel" });
    pub const member_16 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncanplay" });
    pub const member_17 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncanplaythrough" });
    pub const member_18 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onchange" });
    pub const member_19 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onclick" });
    pub const member_20 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onclose" });
    pub const member_21 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncommand" });
    pub const member_22 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncontextlost" });
    pub const member_23 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncontextmenu" });
    pub const member_24 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncontextrestored" });
    pub const member_25 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncopy" });
    pub const member_26 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncuechange" });
    pub const member_27 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oncut" });
    pub const member_28 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondblclick" });
    pub const member_29 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondrag" });
    pub const member_30 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondragend" });
    pub const member_31 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondragenter" });
    pub const member_32 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondragleave" });
    pub const member_33 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondragover" });
    pub const member_34 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondragstart" });
    pub const member_35 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondrop" });
    pub const member_36 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ondurationchange" });
    pub const member_37 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onemptied" });
    pub const member_38 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onended" });
    pub const member_39 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onerror" });
    pub const member_40 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onfencedtreeclick" });
    pub const member_41 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onfocus" });
    pub const member_42 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onformdata" });
    pub const member_43 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ongotpointercapture" });
    pub const member_44 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oninput" });
    pub const member_45 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oninstallresult" });
    pub const member_46 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "oninvalid" });
    pub const member_47 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onkeydown" });
    pub const member_48 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onkeypress" });
    pub const member_49 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onkeyup" });
    pub const member_50 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onload" });
    pub const member_51 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onloadeddata" });
    pub const member_52 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onloadedmetadata" });
    pub const member_53 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onloadstart" });
    pub const member_54 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onlostpointercapture" });
    pub const member_55 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmousedown" });
    pub const member_56 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmouseenter" });
    pub const member_57 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmouseleave" });
    pub const member_58 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmousemove" });
    pub const member_59 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmouseout" });
    pub const member_60 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmouseover" });
    pub const member_61 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onmouseup" });
    pub const member_62 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onoverscrollcancel" });
    pub const member_63 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onoverscrollchanging" });
    pub const member_64 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onoverscrollend" });
    pub const member_65 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onoverscrollstart" });
    pub const member_66 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpaste" });
    pub const member_67 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpause" });
    pub const member_68 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onplay" });
    pub const member_69 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onplaying" });
    pub const member_70 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointercancel" });
    pub const member_71 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerdown" });
    pub const member_72 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerenter" });
    pub const member_73 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerleave" });
    pub const member_74 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointermove" });
    pub const member_75 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerout" });
    pub const member_76 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerover" });
    pub const member_77 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerrawupdate" });
    pub const member_78 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onpointerup" });
    pub const member_79 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onprogress" });
    pub const member_80 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onratechange" });
    pub const member_81 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onreset" });
    pub const member_82 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onresize" });
    pub const member_83 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onscroll" });
    pub const member_84 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onscrollend" });
    pub const member_85 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onsecuritypolicyviolation" });
    pub const member_86 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onseeked" });
    pub const member_87 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onseeking" });
    pub const member_88 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onselect" });
    pub const member_89 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onselectionchange" });
    pub const member_90 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onselectstart" });
    pub const member_91 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onslotchange" });
    pub const member_92 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onsnapchanged" });
    pub const member_93 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onsnapchanging" });
    pub const member_94 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onstalled" });
    pub const member_95 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onsubmit" });
    pub const member_96 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onsuspend" });
    pub const member_97 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontimeupdate" });
    pub const member_98 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontoggle" });
    pub const member_99 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontouchcancel" });
    pub const member_100 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontouchend" });
    pub const member_101 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontouchmove" });
    pub const member_102 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontouchstart" });
    pub const member_103 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontransitioncancel" });
    pub const member_104 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontransitionend" });
    pub const member_105 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontransitionrun" });
    pub const member_106 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ontransitionstart" });
    pub const member_107 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onvolumechange" });
    pub const member_108 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onwaiting" });
    pub const member_109 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onwebkitanimationend" });
    pub const member_110 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onwebkitanimationiteration" });
    pub const member_111 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onwebkitanimationstart" });
    pub const member_112 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onwebkittransitionend" });
    pub const member_113 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onwheel" });
    pub const member_114 = bridge.accessor(Stub.getNull, null, .{ .js_name = "style" });
    pub const member_115 = bridge.accessor(Stub.getZero, Stub.setNull, .{ .js_name = "tabIndex" });
    pub const member_116 = bridge.function(Stub.noop, .{ .length = 0, .js_name = "blur" });
    pub const member_117 = bridge.function(Stub.noop, .{ .length = 0, .js_name = "focus" });
};
