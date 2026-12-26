// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_color_buffer_float.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_color_buffer_float",
    .name = "WEBGL_color_buffer_float",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_color_buffer_float.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "WEBGL_color_buffer_float/constant/FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT/98d88d927cb6935784ea3425", .name = "FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_color_buffer_float.idl", .source_line = 9, .structural_status = .integrated },
        .{ .id = "WEBGL_color_buffer_float/constant/RGBA32F_EXT/a94f7f82958b2c945e9d5369", .name = "RGBA32F_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"RGBA32F_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_color_buffer_float.idl", .source_line = 8, .structural_status = .integrated },
        .{ .id = "WEBGL_color_buffer_float/constant/UNSIGNED_NORMALIZED_EXT/6678cffb1a23b7ab9549008d", .name = "UNSIGNED_NORMALIZED_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"UNSIGNED_NORMALIZED_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_color_buffer_float.idl", .source_line = 10, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
