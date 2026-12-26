// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: OES_shader_multisample_interpolation.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/OES_shader_multisample_interpolation",
    .name = "OES_shader_multisample_interpolation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "OES_shader_multisample_interpolation.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "OES_shader_multisample_interpolation/constant/FRAGMENT_INTERPOLATION_OFFSET_BITS_OES/2608e149d3c638a1b1400209", .name = "FRAGMENT_INTERPOLATION_OFFSET_BITS_OES", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"FRAGMENT_INTERPOLATION_OFFSET_BITS_OES\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "OES_shader_multisample_interpolation.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "OES_shader_multisample_interpolation/constant/MAX_FRAGMENT_INTERPOLATION_OFFSET_OES/c7ed49d3f53003d1514f9613", .name = "MAX_FRAGMENT_INTERPOLATION_OFFSET_OES", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MAX_FRAGMENT_INTERPOLATION_OFFSET_OES\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "OES_shader_multisample_interpolation.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "OES_shader_multisample_interpolation/constant/MIN_FRAGMENT_INTERPOLATION_OFFSET_OES/84a6b10139a3d2226bdfc461", .name = "MIN_FRAGMENT_INTERPOLATION_OFFSET_OES", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MIN_FRAGMENT_INTERPOLATION_OFFSET_OES\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "OES_shader_multisample_interpolation.idl", .source_line = 8, .structural_status = .integrated }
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
