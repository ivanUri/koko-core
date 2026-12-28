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
        pub const name = "MLGraphBuilder";
        pub const exposure_contexts = &.{ "Window", "Worker" };
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 1 });
    pub const member_1 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "abs" });
    pub const member_2 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "add" });
    pub const member_3 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "argMax" });
    pub const member_4 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "argMin" });
    pub const member_5 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "averagePool2d" });
    pub const member_6 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "batchNormalization" });
    pub const member_7 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "build" });
    pub const member_8 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "cast" });
    pub const member_9 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "ceil" });
    pub const member_10 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "clamp" });
    pub const member_11 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "concat" });
    pub const member_12 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "constant" });
    pub const member_13 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "conv2d" });
    pub const member_14 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "convTranspose2d" });
    pub const member_15 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "cos" });
    pub const member_16 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "cumulativeSum" });
    pub const member_17 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "dequantizeLinear" });
    pub const member_18 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "div" });
    pub const member_19 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "elu" });
    pub const member_20 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "equal" });
    pub const member_21 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "erf" });
    pub const member_22 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "exp" });
    pub const member_23 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "expand" });
    pub const member_24 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "floor" });
    pub const member_25 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "gather" });
    pub const member_26 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "gatherElements" });
    pub const member_27 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "gatherND" });
    pub const member_28 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "gelu" });
    pub const member_29 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "gemm" });
    pub const member_30 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "greater" });
    pub const member_31 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "greaterOrEqual" });
    pub const member_32 = bridge.function(Stub.returnSequence, .{ .length = 5, .js_name = "gru" });
    pub const member_33 = bridge.function(Stub.returnUndefined, .{ .length = 5, .js_name = "gruCell" });
    pub const member_34 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "hardSigmoid" });
    pub const member_35 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "hardSwish" });
    pub const member_36 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "identity" });
    pub const member_37 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "input" });
    pub const member_38 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "instanceNormalization" });
    pub const member_39 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "isInfinite" });
    pub const member_40 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "isNaN" });
    pub const member_41 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "l2Pool2d" });
    pub const member_42 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "layerNormalization" });
    pub const member_43 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "leakyRelu" });
    pub const member_44 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "lesser" });
    pub const member_45 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "lesserOrEqual" });
    pub const member_46 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "linear" });
    pub const member_47 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "log" });
    pub const member_48 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "logicalAnd" });
    pub const member_49 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "logicalNot" });
    pub const member_50 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "logicalOr" });
    pub const member_51 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "logicalXor" });
    pub const member_52 = bridge.function(Stub.returnSequence, .{ .length = 5, .js_name = "lstm" });
    pub const member_53 = bridge.function(Stub.returnSequence, .{ .length = 6, .js_name = "lstmCell" });
    pub const member_54 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "matmul" });
    pub const member_55 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "max" });
    pub const member_56 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "maxPool2d" });
    pub const member_57 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "min" });
    pub const member_58 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "mul" });
    pub const member_59 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "neg" });
    pub const member_60 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "notEqual" });
    pub const member_61 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "pad" });
    pub const member_62 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "pow" });
    pub const member_63 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "prelu" });
    pub const member_64 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "quantizeLinear" });
    pub const member_65 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reciprocal" });
    pub const member_66 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceL1" });
    pub const member_67 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceL2" });
    pub const member_68 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceLogSum" });
    pub const member_69 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceLogSumExp" });
    pub const member_70 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceMax" });
    pub const member_71 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceMean" });
    pub const member_72 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceMin" });
    pub const member_73 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceProduct" });
    pub const member_74 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceSum" });
    pub const member_75 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reduceSumSquare" });
    pub const member_76 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "relu" });
    pub const member_77 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "resample2d" });
    pub const member_78 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "reshape" });
    pub const member_79 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "reverse" });
    pub const member_80 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "roundEven" });
    pub const member_81 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "scatterElements" });
    pub const member_82 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "scatterND" });
    pub const member_83 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "sigmoid" });
    pub const member_84 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "sign" });
    pub const member_85 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "sin" });
    pub const member_86 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "slice" });
    pub const member_87 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "softmax" });
    pub const member_88 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "softplus" });
    pub const member_89 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "softsign" });
    pub const member_90 = bridge.function(Stub.returnSequence, .{ .length = 2, .js_name = "split" });
    pub const member_91 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "sqrt" });
    pub const member_92 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "sub" });
    pub const member_93 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "tan" });
    pub const member_94 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "tanh" });
    pub const member_95 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "tile" });
    pub const member_96 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "transpose" });
    pub const member_97 = bridge.function(Stub.returnUndefined, .{ .length = 1, .js_name = "triangular" });
    pub const member_98 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "where" });
};
