// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:502
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUBindGroupLayoutEntry",
    .name = "GPUBindGroupLayoutEntry",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 502,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/binding/6ac5ca1437bb70efb6f3ba15", .name = "binding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"binding\",\"static\":false,\"special\":[],\"type\":\"GPUIndex32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUIndex32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIndex32", .name = "GPUIndex32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 503, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/buffer/6b581235b7dd61d6ee3fa395", .name = "buffer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"buffer\",\"static\":false,\"special\":[],\"type\":\"GPUBufferBindingLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUBufferBindingLayout", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUBufferBindingLayout", .name = "GPUBufferBindingLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 506, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/externalTexture/8513ecb76fe33e50d34a6c1d", .name = "externalTexture", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"externalTexture\",\"static\":false,\"special\":[],\"type\":\"GPUExternalTextureBindingLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUExternalTextureBindingLayout", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUExternalTextureBindingLayout", .name = "GPUExternalTextureBindingLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 510, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/sampler/9b10e82b8d64fb90b9e1a295", .name = "sampler", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampler\",\"static\":false,\"special\":[],\"type\":\"GPUSamplerBindingLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUSamplerBindingLayout", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUSamplerBindingLayout", .name = "GPUSamplerBindingLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 507, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/storageTexture/63a2859bd491475ba9527b41", .name = "storageTexture", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"storageTexture\",\"static\":false,\"special\":[],\"type\":\"GPUStorageTextureBindingLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUStorageTextureBindingLayout", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUStorageTextureBindingLayout", .name = "GPUStorageTextureBindingLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 509, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/texture/ef557f96b286e3c47363b8d6", .name = "texture", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"texture\",\"static\":false,\"special\":[],\"type\":\"GPUTextureBindingLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUTextureBindingLayout", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUTextureBindingLayout", .name = "GPUTextureBindingLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 508, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBindGroupLayoutEntry/dictionary-member/visibility/0d65f52f6b6e242b20384fca", .name = "visibility", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"visibility\",\"static\":false,\"special\":[],\"type\":\"GPUShaderStageFlags\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUShaderStageFlags", .kind = .typedef, .native_kind = .typedef, .idl = "GPUShaderStageFlags", .name = "GPUShaderStageFlags", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 504, .structural_status = .integrated }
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
