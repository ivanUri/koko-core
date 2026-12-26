// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_blend_func_extended.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_blend_func_extended",
    .name = "WEBGL_blend_func_extended",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_blend_func_extended.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WEBGL_blend_func_extended/constant/MAX_DUAL_SOURCE_DRAW_BUFFERS_WEBGL/1c02bb04ad599624ffd8a352", .name = "MAX_DUAL_SOURCE_DRAW_BUFFERS_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MAX_DUAL_SOURCE_DRAW_BUFFERS_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_blend_func_extended.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_blend_func_extended/constant/ONE_MINUS_SRC1_ALPHA_WEBGL/6d682c15ddc0358cb02ed861", .name = "ONE_MINUS_SRC1_ALPHA_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"ONE_MINUS_SRC1_ALPHA_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_blend_func_extended.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_blend_func_extended/constant/ONE_MINUS_SRC1_COLOR_WEBGL/b54ce007f4e5f2efb1c5671b", .name = "ONE_MINUS_SRC1_COLOR_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"ONE_MINUS_SRC1_COLOR_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_blend_func_extended.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_blend_func_extended/constant/SRC1_ALPHA_WEBGL/986527000129a2b1911dd986", .name = "SRC1_ALPHA_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SRC1_ALPHA_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_blend_func_extended.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_blend_func_extended/constant/SRC1_COLOR_WEBGL/58a17ede4dec29abacc60205", .name = "SRC1_COLOR_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SRC1_COLOR_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_blend_func_extended.idl", .source_line = 8, .structural_status = .integrated }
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
