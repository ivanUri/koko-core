// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:948
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUCopyExternalImageSourceInfo",
    .name = "GPUCopyExternalImageSourceInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 948,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUCopyExternalImageSourceInfo/dictionary-member/flipY/b75ce221c2f62b47cad8b7ce", .name = "flipY", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"flipY\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 951, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCopyExternalImageSourceInfo/dictionary-member/origin/7658fa7f505d45417b8cc878", .name = "origin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"GPUOrigin2D\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUOrigin2D", .kind = .typedef, .native_kind = .typedef, .idl = "GPUOrigin2D", .name = "GPUOrigin2D", .nullable = false, .target = &.{ .id = "union/af085db25c1930b5a44c8054", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 950, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCopyExternalImageSourceInfo/dictionary-member/source/67583448df47d2224cd0a48c", .name = "source", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"GPUCopyExternalImageSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUCopyExternalImageSource", .kind = .typedef, .native_kind = .typedef, .idl = "GPUCopyExternalImageSource", .name = "GPUCopyExternalImageSource", .nullable = false, .target = &.{ .id = "union/7b4950eb4e9d9456359f8e92", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 949, .structural_status = .integrated }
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
