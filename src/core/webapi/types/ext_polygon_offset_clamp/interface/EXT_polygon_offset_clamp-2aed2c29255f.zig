// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_polygon_offset_clamp.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_polygon_offset_clamp",
    .name = "EXT_polygon_offset_clamp",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_polygon_offset_clamp.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_polygon_offset_clamp/constant/POLYGON_OFFSET_CLAMP_EXT/31a4465442bd921b19011e30", .name = "POLYGON_OFFSET_CLAMP_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"POLYGON_OFFSET_CLAMP_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_polygon_offset_clamp.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "EXT_polygon_offset_clamp/operation/polygonOffsetClampEXT/8bc24548aab3a862ee1bbc7e", .name = "polygonOffsetClampEXT", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"polygonOffsetClampEXT\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"GLfloat\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GLfloat\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GLfloat\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "factor", .type = .{ .id = "webref/typedef/GLfloat", .kind = .typedef, .native_kind = .typedef, .idl = "GLfloat", .name = "GLfloat", .nullable = false, .target = &.{ .id = "builtin/unrestricted float", .kind = .builtin, .native_kind = .f32, .idl = "unrestricted float", .name = "unrestricted float", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "units", .type = .{ .id = "webref/typedef/GLfloat", .kind = .typedef, .native_kind = .typedef, .idl = "GLfloat", .name = "GLfloat", .nullable = false, .target = &.{ .id = "builtin/unrestricted float", .kind = .builtin, .native_kind = .f32, .idl = "unrestricted float", .name = "unrestricted float", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "clamp", .type = .{ .id = "webref/typedef/GLfloat", .kind = .typedef, .native_kind = .typedef, .idl = "GLfloat", .name = "GLfloat", .nullable = false, .target = &.{ .id = "builtin/unrestricted float", .kind = .builtin, .native_kind = .f32, .idl = "unrestricted float", .name = "unrestricted float", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "EXT_polygon_offset_clamp.idl", .source_line = 10, .structural_status = .integrated }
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
