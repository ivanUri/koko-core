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
        pub const name = "WEBGL_compressed_texture_astc";
        pub const exposure_contexts = &.{ "Window", "Worker" };
        pub const secure_context = false;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const COMPRESSED_RGBA_ASTC_10x10_KHR = bridge.property(0x93BB, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_10x5_KHR = bridge.property(0x93B8, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_10x6_KHR = bridge.property(0x93B9, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_10x8_KHR = bridge.property(0x93BA, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_12x10_KHR = bridge.property(0x93BC, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_12x12_KHR = bridge.property(0x93BD, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_4x4_KHR = bridge.property(0x93B0, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_5x4_KHR = bridge.property(0x93B1, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_5x5_KHR = bridge.property(0x93B2, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_6x5_KHR = bridge.property(0x93B3, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_6x6_KHR = bridge.property(0x93B4, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_8x5_KHR = bridge.property(0x93B5, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_8x6_KHR = bridge.property(0x93B6, .{ .template = true });
    pub const COMPRESSED_RGBA_ASTC_8x8_KHR = bridge.property(0x93B7, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR = bridge.property(0x93DB, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR = bridge.property(0x93D8, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR = bridge.property(0x93D9, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR = bridge.property(0x93DA, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR = bridge.property(0x93DC, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR = bridge.property(0x93DD, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR = bridge.property(0x93D0, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR = bridge.property(0x93D1, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR = bridge.property(0x93D2, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR = bridge.property(0x93D3, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR = bridge.property(0x93D4, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR = bridge.property(0x93D5, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR = bridge.property(0x93D6, .{ .template = true });
    pub const COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR = bridge.property(0x93D7, .{ .template = true });
    pub const member_28 = bridge.function(Stub.returnUndefined, .{ .length = 0, .js_name = "getSupportedProfiles" });
};
