// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:934
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUCopyExternalImageDestInfo",
    .name = "GPUCopyExternalImageDestInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 934,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "GPUTexelCopyTextureInfo",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/GPUCopyExternalImageDestInfo/dictionary-member/colorSpace/b3a88146d26fa24fe6ab995f", .name = "colorSpace", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpace\",\"static\":false,\"special\":[],\"type\":\"PredefinedColorSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PredefinedColorSpace", .kind = .@"enum", .native_kind = .@"enum", .idl = "PredefinedColorSpace", .name = "PredefinedColorSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"srgb\"", .source_file = "webgpu.idl", .source_line = 936, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUCopyExternalImageDestInfo/dictionary-member/premultipliedAlpha/70ceab0530844a16138f33af", .name = "premultipliedAlpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"premultipliedAlpha\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 937, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
