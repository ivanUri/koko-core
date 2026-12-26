// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_color_buffer_half_float.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_color_buffer_half_float",
    .name = "EXT_color_buffer_half_float",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_color_buffer_half_float.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_color_buffer_half_float/constant/FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT/98d88d927cb6935784ea3425", .name = "FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_color_buffer_half_float.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "EXT_color_buffer_half_float/constant/RGB16F_EXT/7d0e3828e47d7390bd7c8f6b", .name = "RGB16F_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"RGB16F_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_color_buffer_half_float.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "EXT_color_buffer_half_float/constant/RGBA16F_EXT/9247200646b10e6b44fbc87e", .name = "RGBA16F_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"RGBA16F_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_color_buffer_half_float.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "EXT_color_buffer_half_float/constant/UNSIGNED_NORMALIZED_EXT/6678cffb1a23b7ab9549008d", .name = "UNSIGNED_NORMALIZED_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"UNSIGNED_NORMALIZED_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_color_buffer_half_float.idl", .source_line = 11, .structural_status = .integrated }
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
