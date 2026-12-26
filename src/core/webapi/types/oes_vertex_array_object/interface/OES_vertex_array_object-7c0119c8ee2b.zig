// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: OES_vertex_array_object.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/OES_vertex_array_object",
    .name = "OES_vertex_array_object",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "OES_vertex_array_object.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "OES_vertex_array_object/constant/VERTEX_ARRAY_BINDING_OES/aaae8156cb84b01c15a3d6b7", .name = "VERTEX_ARRAY_BINDING_OES", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"VERTEX_ARRAY_BINDING_OES\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "OES_vertex_array_object.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "OES_vertex_array_object/operation/bindVertexArrayOES/d4968091fc2064673e6ceedf", .name = "bindVertexArrayOES", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"bindVertexArrayOES\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"WebGLVertexArrayObjectOES?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "arrayObject", .type = .{ .id = "webref/interface/WebGLVertexArrayObjectOES", .kind = .interface, .native_kind = .reference, .idl = "WebGLVertexArrayObjectOES", .name = "WebGLVertexArrayObjectOES", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "OES_vertex_array_object.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "OES_vertex_array_object/operation/createVertexArrayOES/e79e8e2d92e12cf8b21899e7", .name = "createVertexArrayOES", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createVertexArrayOES\",\"static\":false,\"special\":[],\"type\":\"WebGLVertexArrayObjectOES\",\"returnType\":\"WebGLVertexArrayObjectOES\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebGLVertexArrayObjectOES", .kind = .interface, .native_kind = .reference, .idl = "WebGLVertexArrayObjectOES", .name = "WebGLVertexArrayObjectOES", .nullable = false }, .return_type = .{ .id = "webref/interface/WebGLVertexArrayObjectOES", .kind = .interface, .native_kind = .reference, .idl = "WebGLVertexArrayObjectOES", .name = "WebGLVertexArrayObjectOES", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "OES_vertex_array_object.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "OES_vertex_array_object/operation/deleteVertexArrayOES/8dc6d2e65f6eba4594c7d3e4", .name = "deleteVertexArrayOES", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"deleteVertexArrayOES\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"WebGLVertexArrayObjectOES?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "arrayObject", .type = .{ .id = "webref/interface/WebGLVertexArrayObjectOES", .kind = .interface, .native_kind = .reference, .idl = "WebGLVertexArrayObjectOES", .name = "WebGLVertexArrayObjectOES", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "OES_vertex_array_object.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "OES_vertex_array_object/operation/isVertexArrayOES/22ce7b1bf0d0a0cd9940071c", .name = "isVertexArrayOES", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isVertexArrayOES\",\"static\":false,\"special\":[],\"type\":\"GLboolean\",\"returnType\":\"GLboolean\",\"arguments\":[{\"type\":\"WebGLVertexArrayObjectOES?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLboolean", .kind = .typedef, .native_kind = .typedef, .idl = "GLboolean", .name = "GLboolean", .nullable = false, .target = &.{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } }, .return_type = .{ .id = "webref/typedef/GLboolean", .kind = .typedef, .native_kind = .typedef, .idl = "GLboolean", .name = "GLboolean", .nullable = false, .target = &.{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } }, .arguments = &.{ .{ .name = "arrayObject", .type = .{ .id = "webref/interface/WebGLVertexArrayObjectOES", .kind = .interface, .native_kind = .reference, .idl = "WebGLVertexArrayObjectOES", .name = "WebGLVertexArrayObjectOES", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "OES_vertex_array_object.idl", .source_line = 16, .structural_status = .integrated }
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
