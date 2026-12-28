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
        pub const name = "CSSPositionTryDescriptors";
        pub const exposure_contexts = &.{ "Window" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "align-self" });
    pub const member_1 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "alignSelf" });
    pub const member_2 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "block-size" });
    pub const member_3 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "blockSize" });
    pub const member_4 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "bottom" });
    pub const member_5 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "height" });
    pub const member_6 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inline-size" });
    pub const member_7 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inlineSize" });
    pub const member_8 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset" });
    pub const member_9 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset-block" });
    pub const member_10 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset-block-end" });
    pub const member_11 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset-block-start" });
    pub const member_12 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset-inline" });
    pub const member_13 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset-inline-end" });
    pub const member_14 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "inset-inline-start" });
    pub const member_15 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "insetBlock" });
    pub const member_16 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "insetBlockEnd" });
    pub const member_17 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "insetBlockStart" });
    pub const member_18 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "insetInline" });
    pub const member_19 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "insetInlineEnd" });
    pub const member_20 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "insetInlineStart" });
    pub const member_21 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "justify-self" });
    pub const member_22 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "justifySelf" });
    pub const member_23 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "left" });
    pub const member_24 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin" });
    pub const member_25 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-block" });
    pub const member_26 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-block-end" });
    pub const member_27 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-block-start" });
    pub const member_28 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-bottom" });
    pub const member_29 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-inline" });
    pub const member_30 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-inline-end" });
    pub const member_31 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-inline-start" });
    pub const member_32 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-left" });
    pub const member_33 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-right" });
    pub const member_34 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "margin-top" });
    pub const member_35 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginBlock" });
    pub const member_36 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginBlockEnd" });
    pub const member_37 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginBlockStart" });
    pub const member_38 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginBottom" });
    pub const member_39 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginInline" });
    pub const member_40 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginInlineEnd" });
    pub const member_41 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginInlineStart" });
    pub const member_42 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginLeft" });
    pub const member_43 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginRight" });
    pub const member_44 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "marginTop" });
    pub const member_45 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "max-block-size" });
    pub const member_46 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "max-height" });
    pub const member_47 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "max-inline-size" });
    pub const member_48 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "max-width" });
    pub const member_49 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "maxBlockSize" });
    pub const member_50 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "maxHeight" });
    pub const member_51 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "maxInlineSize" });
    pub const member_52 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "maxWidth" });
    pub const member_53 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "min-block-size" });
    pub const member_54 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "min-height" });
    pub const member_55 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "min-inline-size" });
    pub const member_56 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "min-width" });
    pub const member_57 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "minBlockSize" });
    pub const member_58 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "minHeight" });
    pub const member_59 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "minInlineSize" });
    pub const member_60 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "minWidth" });
    pub const member_61 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "place-self" });
    pub const member_62 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "placeSelf" });
    pub const member_63 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "position-anchor" });
    pub const member_64 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "position-area" });
    pub const member_65 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "positionAnchor" });
    pub const member_66 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "positionArea" });
    pub const member_67 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "right" });
    pub const member_68 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "top" });
    pub const member_69 = bridge.accessor(Stub.getEmptyString, Stub.setNull, .{ .js_name = "width" });
};
