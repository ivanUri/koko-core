// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:143
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRProjectionLayerInit",
    .name = "XRProjectionLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 143,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRProjectionLayerInit/dictionary-member/clearOnAccess/ccab40ea0bc612fc1935b273", .name = "clearOnAccess", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clearOnAccess\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webxrlayers.idl", .source_line = 148, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRProjectionLayerInit/dictionary-member/colorFormat/23c7de0b9bfbca03d995367a", .name = "colorFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorFormat\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 x1908", .source_file = "webxrlayers.idl", .source_line = 145, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRProjectionLayerInit/dictionary-member/depthFormat/5f95f92be6285dc1979e325d", .name = "depthFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthFormat\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 x1902", .source_file = "webxrlayers.idl", .source_line = 146, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRProjectionLayerInit/dictionary-member/scaleFactor/88549fff4fabd7096eabb330", .name = "scaleFactor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scaleFactor\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1.0", .source_file = "webxrlayers.idl", .source_line = 147, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRProjectionLayerInit/dictionary-member/textureType/03f690f29e5c486a5dfcffdc", .name = "textureType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textureType\",\"static\":false,\"special\":[],\"type\":\"XRTextureType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRTextureType", .kind = .enum, .native_kind = .enum, .idl = "XRTextureType", .name = "XRTextureType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"texture\"", .source_file = "webxrlayers.idl", .source_line = 144, .structural_status = .integrated }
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
