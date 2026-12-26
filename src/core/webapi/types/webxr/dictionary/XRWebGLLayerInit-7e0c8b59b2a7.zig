// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:206
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRWebGLLayerInit",
    .name = "XRWebGLLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 206,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRWebGLLayerInit/dictionary-member/alpha/0f5d1af49ef271db40df23a5", .name = "alpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webxr.idl", .source_line = 210, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRWebGLLayerInit/dictionary-member/antialias/a93d87afaf56cc4655321e4a", .name = "antialias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"antialias\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webxr.idl", .source_line = 207, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRWebGLLayerInit/dictionary-member/depth/37bb3398bcffbeaa71789295", .name = "depth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depth\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webxr.idl", .source_line = 208, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRWebGLLayerInit/dictionary-member/framebufferScaleFactor/5ec43cac9c427bf7e008488b", .name = "framebufferScaleFactor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"framebufferScaleFactor\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1.0", .source_file = "webxr.idl", .source_line = 212, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRWebGLLayerInit/dictionary-member/ignoreDepthValues/5a90166f08ef2e7e3afe9be9", .name = "ignoreDepthValues", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ignoreDepthValues\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webxr.idl", .source_line = 211, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRWebGLLayerInit/dictionary-member/stencil/00140b93e2085b867258f4a2", .name = "stencil", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stencil\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webxr.idl", .source_line = 209, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
