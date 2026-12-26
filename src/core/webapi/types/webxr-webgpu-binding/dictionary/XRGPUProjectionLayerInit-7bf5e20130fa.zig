// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-webgpu-binding.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRGPUProjectionLayerInit",
    .name = "XRGPUProjectionLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-webgpu-binding.idl",
    .source_line = 19,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRGPUProjectionLayerInit/dictionary-member/colorFormat/23c7de0b9bfbca03d995367a", .name = "colorFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUProjectionLayerInit/dictionary-member/depthStencilFormat/c819f2fc1b8f00fb5a239f5f", .name = "depthStencilFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthStencilFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUProjectionLayerInit/dictionary-member/scaleFactor/88549fff4fabd7096eabb330", .name = "scaleFactor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scaleFactor\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1.0", .source_file = "webxr-webgpu-binding.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUProjectionLayerInit/dictionary-member/textureUsage/158fffb02b9d2c8b2835aecc", .name = "textureUsage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textureUsage\",\"static\":false,\"special\":[],\"type\":\"GPUTextureUsageFlags\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUTextureUsageFlags", .kind = .typedef, .native_kind = .typedef, .idl = "GPUTextureUsageFlags", .name = "GPUTextureUsageFlags", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 x10", .source_file = "webxr-webgpu-binding.idl", .source_line = 22, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
