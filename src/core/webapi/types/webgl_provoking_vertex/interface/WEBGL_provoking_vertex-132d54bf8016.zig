// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_provoking_vertex.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_provoking_vertex",
    .name = "WEBGL_provoking_vertex",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_provoking_vertex.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WEBGL_provoking_vertex/constant/FIRST_VERTEX_CONVENTION_WEBGL/fef455db5aa4f52155f42bfe", .name = "FIRST_VERTEX_CONVENTION_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"FIRST_VERTEX_CONVENTION_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_provoking_vertex.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_provoking_vertex/constant/LAST_VERTEX_CONVENTION_WEBGL/b62c44732be3121d611f685f", .name = "LAST_VERTEX_CONVENTION_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"LAST_VERTEX_CONVENTION_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_provoking_vertex.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_provoking_vertex/constant/PROVOKING_VERTEX_WEBGL/18ccd36e6e5cb6d3c8f6d6e0", .name = "PROVOKING_VERTEX_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"PROVOKING_VERTEX_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_provoking_vertex.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_provoking_vertex/operation/provokingVertexWEBGL/b85589cb6ac0fd176ac50f02", .name = "provokingVertexWEBGL", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"provokingVertexWEBGL\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"GLenum\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "provokeMode", .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "WEBGL_provoking_vertex.idl", .source_line = 12, .structural_status = .integrated }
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
