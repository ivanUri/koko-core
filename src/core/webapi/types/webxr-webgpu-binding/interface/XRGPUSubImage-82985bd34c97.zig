// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-webgpu-binding.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRGPUSubImage",
    .name = "XRGPUSubImage",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-webgpu-binding.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "XRSubImage",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRGPUSubImage/attribute/colorTexture/9abe264009168e6bc2a5fd47", .name = "colorTexture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colorTexture\",\"static\":false,\"special\":[],\"type\":\"GPUTexture\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "XRGPUSubImage/attribute/depthStencilTexture/2d4c11ef92c531601e8ee2f6", .name = "depthStencilTexture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"depthStencilTexture\",\"static\":false,\"special\":[],\"type\":\"GPUTexture?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "XRGPUSubImage/attribute/motionVectorTexture/1a5341949456dbd304fabde2", .name = "motionVectorTexture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"motionVectorTexture\",\"static\":false,\"special\":[],\"type\":\"GPUTexture?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "XRGPUSubImage/operation/getViewDescriptor/09d97a3e8393a8a819ce0e76", .name = "getViewDescriptor", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getViewDescriptor\",\"static\":false,\"special\":[],\"type\":\"GPUTextureViewDescriptor\",\"returnType\":\"GPUTextureViewDescriptor\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUTextureViewDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUTextureViewDescriptor", .name = "GPUTextureViewDescriptor", .nullable = false }, .return_type = .{ .id = "webref/dictionary/GPUTextureViewDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUTextureViewDescriptor", .name = "GPUTextureViewDescriptor", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 16, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
