// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_texture_compression_bptc.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_texture_compression_bptc",
    .name = "EXT_texture_compression_bptc",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_texture_compression_bptc.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_texture_compression_bptc/constant/COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT/5dd9b8554ff73a4dab1496fa", .name = "COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_bptc.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_compression_bptc/constant/COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT/85db34fe0190cb9f482e75a8", .name = "COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_bptc.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_compression_bptc/constant/COMPRESSED_RGBA_BPTC_UNORM_EXT/e09ef83b7e35b44506866a83", .name = "COMPRESSED_RGBA_BPTC_UNORM_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGBA_BPTC_UNORM_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_bptc.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_compression_bptc/constant/COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT/dcd41b9a033151cb0a5f3fbd", .name = "COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_bptc.idl", .source_line = 9, .structural_status = .integrated }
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
