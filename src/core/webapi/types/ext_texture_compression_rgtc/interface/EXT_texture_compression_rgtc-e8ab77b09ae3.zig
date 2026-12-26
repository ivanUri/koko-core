// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_texture_compression_rgtc.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_texture_compression_rgtc",
    .name = "EXT_texture_compression_rgtc",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_texture_compression_rgtc.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_texture_compression_rgtc/constant/COMPRESSED_RED_GREEN_RGTC2_EXT/7c5c281802457124e8935125", .name = "COMPRESSED_RED_GREEN_RGTC2_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RED_GREEN_RGTC2_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_rgtc.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_compression_rgtc/constant/COMPRESSED_RED_RGTC1_EXT/f9ce136c86bcbaa51b9c2356", .name = "COMPRESSED_RED_RGTC1_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RED_RGTC1_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_rgtc.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_compression_rgtc/constant/COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT/e49be984b5ced3d779b97642", .name = "COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_rgtc.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_compression_rgtc/constant/COMPRESSED_SIGNED_RED_RGTC1_EXT/de78e1175e6d42c6f62fc6f5", .name = "COMPRESSED_SIGNED_RED_RGTC1_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_SIGNED_RED_RGTC1_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_compression_rgtc.idl", .source_line = 9, .structural_status = .integrated }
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
