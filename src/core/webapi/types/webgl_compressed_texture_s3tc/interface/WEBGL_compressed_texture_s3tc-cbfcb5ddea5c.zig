// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_compressed_texture_s3tc.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_compressed_texture_s3tc",
    .name = "WEBGL_compressed_texture_s3tc",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_compressed_texture_s3tc.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc/constant/COMPRESSED_RGB_S3TC_DXT1_EXT/a9c54e2b73a6b3cfa31707b9", .name = "COMPRESSED_RGB_S3TC_DXT1_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGB_S3TC_DXT1_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc/constant/COMPRESSED_RGBA_S3TC_DXT1_EXT/92db2f186cf4e6ee43acb318", .name = "COMPRESSED_RGBA_S3TC_DXT1_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGBA_S3TC_DXT1_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc/constant/COMPRESSED_RGBA_S3TC_DXT3_EXT/0ff1a0ce7a4d32ba1b4a6072", .name = "COMPRESSED_RGBA_S3TC_DXT3_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGBA_S3TC_DXT3_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_compressed_texture_s3tc/constant/COMPRESSED_RGBA_S3TC_DXT5_EXT/70db344fa020beda0b5d2650", .name = "COMPRESSED_RGBA_S3TC_DXT5_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGBA_S3TC_DXT5_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_s3tc.idl", .source_line = 12, .structural_status = .integrated }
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
