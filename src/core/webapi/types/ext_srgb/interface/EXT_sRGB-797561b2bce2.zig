// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_sRGB.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_sRGB",
    .name = "EXT_sRGB",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_sRGB.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_sRGB/constant/FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING_EXT/21793e0f6f2af53445fb1dc6", .name = "FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_sRGB.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "EXT_sRGB/constant/SRGB_ALPHA_EXT/61929cb87a0d540678f81e5a", .name = "SRGB_ALPHA_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SRGB_ALPHA_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_sRGB.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "EXT_sRGB/constant/SRGB_EXT/bd7876e37186b7da825f4002", .name = "SRGB_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SRGB_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_sRGB.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "EXT_sRGB/constant/SRGB8_ALPHA8_EXT/f855c30ee1d880d1525e7632", .name = "SRGB8_ALPHA8_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SRGB8_ALPHA8_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_sRGB.idl", .source_line = 10, .structural_status = .integrated }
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
