// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgl1.idl:79
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebGLShaderPrecisionFormat",
    .name = "WebGLShaderPrecisionFormat",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgl1.idl",
    .source_line = 79,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WebGLShaderPrecisionFormat/attribute/precision/d04843c27cbd304143cfbb6c", .name = "precision", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"precision\",\"static\":false,\"special\":[],\"type\":\"GLint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLint", .kind = .typedef, .native_kind = .typedef, .idl = "GLint", .name = "GLint", .nullable = false, .target = &.{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgl1.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "WebGLShaderPrecisionFormat/attribute/rangeMax/75638b12fb73db54e6273e6d", .name = "rangeMax", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeMax\",\"static\":false,\"special\":[],\"type\":\"GLint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLint", .kind = .typedef, .native_kind = .typedef, .idl = "GLint", .name = "GLint", .nullable = false, .target = &.{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgl1.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "WebGLShaderPrecisionFormat/attribute/rangeMin/2346d8b31d3fec555e6e8e39", .name = "rangeMin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeMin\",\"static\":false,\"special\":[],\"type\":\"GLint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLint", .kind = .typedef, .native_kind = .typedef, .idl = "GLint", .name = "GLint", .nullable = false, .target = &.{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgl1.idl", .source_line = 80, .structural_status = .integrated }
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
