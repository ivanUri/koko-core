// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:927
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUTexelCopyTextureInfo",
    .name = "GPUTexelCopyTextureInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 927,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUTexelCopyTextureInfo/dictionary-member/aspect/6c726e5cc1f9e3e36ec9c3c7", .name = "aspect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"aspect\",\"static\":false,\"special\":[],\"type\":\"GPUTextureAspect\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureAspect", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureAspect", .name = "GPUTextureAspect", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"all\"", .source_file = "webgpu.idl", .source_line = 931, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTexelCopyTextureInfo/dictionary-member/mipLevel/e6c5a56fa7dad13f8eb0910c", .name = "mipLevel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mipLevel\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 929, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTexelCopyTextureInfo/dictionary-member/origin/7658fa7f505d45417b8cc878", .name = "origin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"GPUOrigin3D\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUOrigin3D", .kind = .typedef, .native_kind = .typedef, .idl = "GPUOrigin3D", .name = "GPUOrigin3D", .nullable = false, .target = &.{ .id = "union/c36a2259fbd20424f472e32d", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 930, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTexelCopyTextureInfo/dictionary-member/texture/ef557f96b286e3c47363b8d6", .name = "texture", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"texture\",\"static\":false,\"special\":[],\"type\":\"GPUTexture\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 928, .structural_status = .integrated }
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
