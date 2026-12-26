// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_compressed_texture_s3tc_srgb.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_compressed_texture_s3tc_srgb",
    .name = "WEBGL_compressed_texture_s3tc_srgb",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_compressed_texture_s3tc_srgb.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc_srgb/constant/COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT/dfbfdccbaec070654d6aedcc", .name = "COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc_srgb.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc_srgb/constant/COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT/193062724ae46cd781eaeb87", .name = "COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc_srgb.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc_srgb/constant/COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT/a9b88e1d38b50e639d2e9db0", .name = "COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc_srgb.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc_srgb/constant/COMPRESSED_SRGB_S3TC_DXT1_EXT/8feb1819bc5629c51bf42083", .name = "COMPRESSED_SRGB_S3TC_DXT1_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SRGB_S3TC_DXT1_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc_srgb.idl", .source_line = 9, .structural_status = .integrated }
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
