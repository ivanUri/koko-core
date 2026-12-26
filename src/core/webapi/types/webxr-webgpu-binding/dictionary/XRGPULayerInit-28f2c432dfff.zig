// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-webgpu-binding.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRGPULayerInit",
    .name = "XRGPULayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-webgpu-binding.idl",
    .source_line = 26,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/colorFormat/23c7de0b9bfbca03d995367a", .name = "colorFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/depthStencilFormat/c819f2fc1b8f00fb5a239f5f", .name = "depthStencilFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthStencilFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/isStatic/50a4c1d6a037d4b21ce70a84", .name = "isStatic", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"isStatic\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webxr-webgpu-binding.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/layout/6c415a0ae3b995d4c6974dcd", .name = "layout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"XRLayerLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRLayerLayout", .kind = .enum, .native_kind = .enum, .idl = "XRLayerLayout", .name = "XRLayerLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"mono\"", .source_file = "webxr-webgpu-binding.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/mipLevels/ebd4be4c6b38b376f0f66e08", .name = "mipLevels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mipLevels\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webxr-webgpu-binding.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/space/ad4287f7c9629f9faa17bdb6", .name = "space", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"space\",\"static\":false,\"special\":[],\"type\":\"XRSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/textureUsage/158fffb02b9d2c8b2835aecc", .name = "textureUsage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textureUsage\",\"static\":false,\"special\":[],\"type\":\"GPUTextureUsageFlags\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUTextureUsageFlags", .kind = .typedef, .native_kind = .typedef, .idl = "GPUTextureUsageFlags", .name = "GPUTextureUsageFlags", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 x10", .source_file = "webxr-webgpu-binding.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/viewPixelHeight/d1a2ae4bdbef379fac9adc0c", .name = "viewPixelHeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"viewPixelHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPULayerInit/dictionary-member/viewPixelWidth/f6b80f076e67880e9030f5aa", .name = "viewPixelWidth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"viewPixelWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 32, .structural_status = .integrated }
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
