// Koko generated Web API stub; status: STUB; do not hand-edit.

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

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
fn setNull(_: *Stub, _: js.Value) void {}
fn setNullStatic(_: js.Value) void {}
fn noop() void {}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Stub);
    pub const Meta = struct {
        pub const name = "GPUSupportedLimits";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const constructor = bridge.constructor(Stub.init, .{ .length = 0 });
    pub const member_0 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxBindGroups" });
    pub const member_1 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxBindGroupsPlusVertexBuffers" });
    pub const member_2 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxBindingsPerBindGroup" });
    pub const member_3 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxBufferSize" });
    pub const member_4 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxColorAttachmentBytesPerSample" });
    pub const member_5 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxColorAttachments" });
    pub const member_6 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxComputeInvocationsPerWorkgroup" });
    pub const member_7 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxComputeWorkgroupSizeX" });
    pub const member_8 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxComputeWorkgroupSizeY" });
    pub const member_9 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxComputeWorkgroupSizeZ" });
    pub const member_10 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxComputeWorkgroupsPerDimension" });
    pub const member_11 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxComputeWorkgroupStorageSize" });
    pub const member_12 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxDynamicStorageBuffersPerPipelineLayout" });
    pub const member_13 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxDynamicUniformBuffersPerPipelineLayout" });
    pub const member_14 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxImmediateSize" });
    pub const member_15 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxInterStageShaderVariables" });
    pub const member_16 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxSampledTexturesPerShaderStage" });
    pub const member_17 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxSamplersPerShaderStage" });
    pub const member_18 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageBufferBindingSize" });
    pub const member_19 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageBuffersInFragmentStage" });
    pub const member_20 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageBuffersInVertexStage" });
    pub const member_21 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageBuffersPerShaderStage" });
    pub const member_22 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageTexturesInFragmentStage" });
    pub const member_23 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageTexturesInVertexStage" });
    pub const member_24 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxStorageTexturesPerShaderStage" });
    pub const member_25 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxTextureArrayLayers" });
    pub const member_26 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxTextureDimension1D" });
    pub const member_27 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxTextureDimension2D" });
    pub const member_28 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxTextureDimension3D" });
    pub const member_29 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxUniformBufferBindingSize" });
    pub const member_30 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxUniformBuffersPerShaderStage" });
    pub const member_31 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxVertexAttributes" });
    pub const member_32 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxVertexBufferArrayStride" });
    pub const member_33 = bridge.accessor(Stub.getNull, null, .{ .js_name = "maxVertexBuffers" });
    pub const member_34 = bridge.accessor(Stub.getNull, null, .{ .js_name = "minStorageBufferOffsetAlignment" });
    pub const member_35 = bridge.accessor(Stub.getNull, null, .{ .js_name = "minUniformBufferOffsetAlignment" });
};
