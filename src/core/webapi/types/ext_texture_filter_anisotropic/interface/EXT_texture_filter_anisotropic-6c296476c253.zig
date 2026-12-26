// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_texture_filter_anisotropic.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_texture_filter_anisotropic",
    .name = "EXT_texture_filter_anisotropic",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_texture_filter_anisotropic.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_texture_filter_anisotropic/constant/MAX_TEXTURE_MAX_ANISOTROPY_EXT/543c0440427265cd26a95846", .name = "MAX_TEXTURE_MAX_ANISOTROPY_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MAX_TEXTURE_MAX_ANISOTROPY_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_filter_anisotropic.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "EXT_texture_filter_anisotropic/constant/TEXTURE_MAX_ANISOTROPY_EXT/330eee01f663293e5057a93c", .name = "TEXTURE_MAX_ANISOTROPY_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TEXTURE_MAX_ANISOTROPY_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_filter_anisotropic.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/canvas/WebGLRenderingContext.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
