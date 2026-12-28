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
        pub const name = "WEBGL_shader_pixel_local_storage";
        pub const exposure_contexts = &.{ "Window", "Worker" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const LOAD_OP_CLEAR_WEBGL = bridge.property(0x96E4, .{ .template = true });
    pub const LOAD_OP_LOAD_WEBGL = bridge.property(0x96E5, .{ .template = true });
    pub const LOAD_OP_ZERO_WEBGL = bridge.property(0x96E3, .{ .template = true });
    pub const MAX_COMBINED_DRAW_BUFFERS_AND_PIXEL_LOCAL_STORAGE_PLANES_WEBGL = bridge.property(0x96E1, .{ .template = true });
    pub const MAX_PIXEL_LOCAL_STORAGE_PLANES_WEBGL = bridge.property(0x96E0, .{ .template = true });
    pub const PIXEL_LOCAL_CLEAR_VALUE_FLOAT_WEBGL = bridge.property(0x96EC, .{ .template = true });
    pub const PIXEL_LOCAL_CLEAR_VALUE_INT_WEBGL = bridge.property(0x96ED, .{ .template = true });
    pub const PIXEL_LOCAL_CLEAR_VALUE_UNSIGNED_INT_WEBGL = bridge.property(0x96EE, .{ .template = true });
    pub const PIXEL_LOCAL_INTERNAL_FORMAT_WEBGL = bridge.property(0x96E7, .{ .template = true });
    pub const PIXEL_LOCAL_STORAGE_ACTIVE_PLANES_WEBGL = bridge.property(0x96E2, .{ .template = true });
    pub const PIXEL_LOCAL_TEXTURE_LAYER_WEBGL = bridge.property(0x96EA, .{ .template = true });
    pub const PIXEL_LOCAL_TEXTURE_LEVEL_WEBGL = bridge.property(0x96E9, .{ .template = true });
    pub const PIXEL_LOCAL_TEXTURE_NAME_WEBGL = bridge.property(0x96E8, .{ .template = true });
    pub const PIXEL_LOCAL_USAGE_ALWAYS_NONCOHERENT_BIT_WEBGL = bridge.property(0x1, .{ .template = true });
    pub const PIXEL_LOCAL_USAGE_WEBGL = bridge.property(0x96EB, .{ .template = true });
    pub const STORE_OP_STORE_WEBGL = bridge.property(0x96E6, .{ .template = true });
    pub const member_16 = bridge.function(Stub.noop, .{ .length = 1, .js_name = "beginPixelLocalStorageWEBGL" });
    pub const member_17 = bridge.function(Stub.noop, .{ .length = 1, .js_name = "endPixelLocalStorageWEBGL" });
    pub const member_18 = bridge.function(Stub.noop, .{ .length = 2, .js_name = "framebufferPixelLocalClearValuefvWEBGL" });
    pub const member_19 = bridge.function(Stub.noop, .{ .length = 2, .js_name = "framebufferPixelLocalClearValueivWEBGL" });
    pub const member_20 = bridge.function(Stub.noop, .{ .length = 2, .js_name = "framebufferPixelLocalClearValueuivWEBGL" });
    pub const member_21 = bridge.function(Stub.noop, .{ .length = 5, .js_name = "framebufferTexturePixelLocalStorageWEBGL" });
    pub const member_22 = bridge.function(Stub.returnObject, .{ .length = 2, .js_name = "getFramebufferPixelLocalStorageParameterWEBGL" });
    pub const member_23 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "isCoherent" });
    pub const member_24 = bridge.function(Stub.noop, .{ .length = 0, .js_name = "pixelLocalStorageBarrierWEBGL" });
};
