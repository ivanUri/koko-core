// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");

const Stub = @This();

_frame: *Frame,

pub fn init(frame: *Frame) !*Stub {
    return frame._factory.create(Stub{ ._frame = frame });
}

fn getNull(_: *const Stub) ?bool { return null; }
fn getNullStatic() ?bool { return null; }
fn getFalse(_: *const Stub) bool { return false; }
fn getFalseStatic() bool { return false; }
fn getZero(_: *const Stub) f64 { return 0; }
fn getZeroStatic() f64 { return 0; }
fn getEmptyString(_: *const Stub) []const u8 { return ""; }
fn getEmptyStringStatic() []const u8 { return ""; }
fn getObject(_: *const Stub, frame: *Frame) !js.Value { return frame.js.local.?.newObject().toValue(); }
fn getObjectStatic(frame: *Frame) !js.Value { return frame.js.local.?.newObject().toValue(); }
fn getSequence(_: *const Stub, frame: *Frame) !js.Value { return frame.js.local.?.newArray(0).toValue(); }
fn getSequenceStatic(frame: *Frame) !js.Value { return frame.js.local.?.newArray(0).toValue(); }
fn indexedGet(_: *const Stub, _: u32, frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn indexedSet(_: *Stub, _: u32, _: js.Value, _: *Frame) bool { return false; }
fn indexedDelete(_: *Stub, _: u32, _: *Frame) !bool { return false; }
fn namedGet(_: *const Stub, _: []const u8, frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn namedSet(_: *Stub, _: []const u8, _: js.Value, _: *Frame) bool { return false; }
fn namedDelete(_: *Stub, _: []const u8, _: *Frame) !bool { return false; }
fn getCollectionSize(_: *const Stub) u32 { return 0; }
fn emptyCollectionIterator(_: *const Stub, frame: *Frame) !js.Value { return frame.js.local.?.exec("({ next() { return { done: true, value: undefined }; }, [Symbol.iterator]() { return this; } })", "generated-empty-collection-iterator"); }
fn emptyCollectionIteratorStatic(frame: *Frame) !js.Value { return frame.js.local.?.exec("({ next() { return { done: true, value: undefined }; }, [Symbol.iterator]() { return this; } })", "generated-empty-collection-iterator-static"); }
fn collectionHas(_: *const Stub, _: js.Value) bool { return false; }
fn collectionDelete(_: *const Stub, _: js.Value) bool { return false; }
fn collectionClear(_: *const Stub) void {}
fn collectionForEach(_: *const Stub, _: js.Value, _: js.Value) void {}
fn collectionGet(_: *const Stub, _: js.Value, frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn collectionAdd(_: *const Stub, _: js.Value, frame: *Frame) !js.Value { return frame.js.local.?.newObject().toValue(); }
fn collectionSet(_: *const Stub, _: js.Value, _: js.Value, frame: *Frame) !js.Value { return frame.js.local.?.newObject().toValue(); }
fn getPromise(_: *const Stub, frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }
fn getPromiseStatic(frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }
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
fn returnObject(_: *const Stub, frame: *Frame) !js.Value { return frame.js.local.?.newObject().toValue(); }
fn returnObjectStatic(frame: *Frame) !js.Value { return frame.js.local.?.newObject().toValue(); }
fn returnSequence(_: *const Stub, frame: *Frame) !js.Value { return frame.js.local.?.newArray(0).toValue(); }
fn returnSequenceStatic(frame: *Frame) !js.Value { return frame.js.local.?.newArray(0).toValue(); }
fn resolvePromise(_: *const Stub, frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }
fn resolvePromiseStatic(frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }
fn returnUndefined(_: *const Stub, frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }
fn returnUndefinedStatic(frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }

pub const JsApi = struct {
    pub const bridge = js.Bridge(Stub);
    pub const Meta = struct {
        pub const name = "ElementInternals";
        pub const exposure_contexts = &.{ "Window" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "ariaActiveDescendantElement" });
    pub const member_1 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaAtomic" });
    pub const member_2 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaAutoComplete" });
    pub const member_3 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaBrailleLabel" });
    pub const member_4 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaBrailleRoleDescription" });
    pub const member_5 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaBusy" });
    pub const member_6 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaChecked" });
    pub const member_7 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaColCount" });
    pub const member_8 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaColIndex" });
    pub const member_9 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaColIndexText" });
    pub const member_10 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaColSpan" });
    pub const member_11 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaControlsElements" });
    pub const member_12 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaCurrent" });
    pub const member_13 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaDescribedByElements" });
    pub const member_14 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaDescription" });
    pub const member_15 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaDetailsElements" });
    pub const member_16 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaDisabled" });
    pub const member_17 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaErrorMessageElements" });
    pub const member_18 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaExpanded" });
    pub const member_19 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaFlowToElements" });
    pub const member_20 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaHasPopup" });
    pub const member_21 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaHidden" });
    pub const member_22 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaInvalid" });
    pub const member_23 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaKeyShortcuts" });
    pub const member_24 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaLabel" });
    pub const member_25 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaLabelledByElements" });
    pub const member_26 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaLevel" });
    pub const member_27 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaLive" });
    pub const member_28 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaModal" });
    pub const member_29 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaMultiLine" });
    pub const member_30 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaMultiSelectable" });
    pub const member_31 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaOrientation" });
    pub const member_32 = bridge.accessor(Stub.getSequence, Stub.setNull, .{ .js_name = "ariaOwnsElements" });
    pub const member_33 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaPlaceholder" });
    pub const member_34 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaPosInSet" });
    pub const member_35 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaPressed" });
    pub const member_36 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaReadOnly" });
    pub const member_37 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRelevant" });
    pub const member_38 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRequired" });
    pub const member_39 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRoleDescription" });
    pub const member_40 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRowCount" });
    pub const member_41 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRowIndex" });
    pub const member_42 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRowIndexText" });
    pub const member_43 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaRowSpan" });
    pub const member_44 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaSelected" });
    pub const member_45 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaSetSize" });
    pub const member_46 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaSort" });
    pub const member_47 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaValueMax" });
    pub const member_48 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaValueMin" });
    pub const member_49 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaValueNow" });
    pub const member_50 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "ariaValueText" });
    pub const member_51 = bridge.accessor(Stub.getNull, null, .{ .js_name = "form" });
    pub const member_52 = bridge.accessor(Stub.getNull, null, .{ .js_name = "labels" });
    pub const member_53 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "role" });
    pub const member_54 = bridge.accessor(Stub.getNull, null, .{ .js_name = "shadowRoot" });
    pub const member_55 = bridge.accessor(Stub.getNull, null, .{ .js_name = "states" });
    pub const member_56 = bridge.accessor(Stub.getEmptyString, null, .{ .js_name = "validationMessage" });
    pub const member_57 = bridge.accessor(Stub.getNull, null, .{ .js_name = "validity" });
    pub const member_58 = bridge.accessor(Stub.getFalse, null, .{ .js_name = "willValidate" });
    pub const member_59 = bridge.function(Stub.returnFalse, .{ .length = 0, .js_name = "checkValidity" });
    pub const member_60 = bridge.function(Stub.returnFalse, .{ .length = 0, .js_name = "reportValidity" });
    pub const member_61 = bridge.function(Stub.noop, .{ .length = 1, .js_name = "setFormValue" });
    pub const member_62 = bridge.function(Stub.noop, .{ .length = 0, .js_name = "setValidity" });
};
