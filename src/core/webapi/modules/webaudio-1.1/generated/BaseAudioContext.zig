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
        pub const name = "BaseAudioContext";
        pub const exposure_contexts = &.{ "Window" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "audioWorklet" });
    pub const member_1 = bridge.accessor(Stub.getZero, null, .{ .js_name = "currentTime" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "destination" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "listener" });
    pub const member_4 = bridge.accessor(Stub.getNull, Stub.setNull, .{ .js_name = "onstatechange" });
    pub const member_5 = bridge.accessor(Stub.getZero, null, .{ .js_name = "renderQuantumSize" });
    pub const member_6 = bridge.accessor(Stub.getZero, null, .{ .js_name = "sampleRate" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "state" });
    pub const member_8 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createAnalyser" });
    pub const member_9 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createBiquadFilter" });
    pub const member_10 = bridge.function(Stub.returnUndefined, .{ .length = 3, .js_name = "createBuffer" });
    pub const member_11 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createBufferSource" });
    pub const member_12 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createChannelMerger" });
    pub const member_13 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createChannelSplitter" });
    pub const member_14 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createConstantSource" });
    pub const member_15 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createConvolver" });
    pub const member_16 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createDelay" });
    pub const member_17 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createDynamicsCompressor" });
    pub const member_18 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createGain" });
    pub const member_19 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "createIIRFilter" });
    pub const member_20 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createOscillator" });
    pub const member_21 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createPanner" });
    pub const member_22 = bridge.function(Stub.returnUndefined, .{ .length = 2, .js_name = "createPeriodicWave" });
    pub const member_23 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createScriptProcessor" });
    pub const member_24 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createStereoPanner" });
    pub const member_25 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "createWaveShaper" });
    pub const member_26 = bridge.function(Stub.resolvePromise, .{ .length = 1, .js_name = "decodeAudioData" });
};
