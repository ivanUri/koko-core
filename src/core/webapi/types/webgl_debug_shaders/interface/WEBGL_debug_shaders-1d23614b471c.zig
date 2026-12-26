// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_debug_shaders.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_debug_shaders",
    .name = "WEBGL_debug_shaders",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_debug_shaders.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "WEBGL_debug_shaders/operation/getTranslatedShaderSource/ef3015f026f9baa1dc2bbb77", .name = "getTranslatedShaderSource", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTranslatedShaderSource\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":\"DOMString\",\"arguments\":[{\"type\":\"WebGLShader\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .arguments = &.{.{ .name = "shader", .type = .{ .id = "webref/interface/WebGLShader", .kind = .interface, .native_kind = .reference, .idl = "WebGLShader", .name = "WebGLShader", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "WEBGL_debug_shaders.idl", .source_line = 9, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
