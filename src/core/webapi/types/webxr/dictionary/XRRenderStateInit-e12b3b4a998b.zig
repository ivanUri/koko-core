// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:70
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRRenderStateInit",
    .name = "XRRenderStateInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 70,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRRenderStateInit/dictionary-member/baseLayer/2b694b0c2cff3f72ed3fb659", .name = "baseLayer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"baseLayer\",\"static\":false,\"special\":[],\"type\":\"XRWebGLLayer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRWebGLLayer", .kind = .interface, .native_kind = .reference, .idl = "XRWebGLLayer", .name = "XRWebGLLayer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRenderStateInit/dictionary-member/depthFar/4aee0e2b76e150e27d7583f9", .name = "depthFar", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthFar\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRenderStateInit/dictionary-member/depthNear/b4aca2069a1ee693ac275625", .name = "depthNear", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthNear\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 71, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRenderStateInit/dictionary-member/inlineVerticalFieldOfView/022c593dad403152711231cd", .name = "inlineVerticalFieldOfView", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inlineVerticalFieldOfView\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRenderStateInit/dictionary-member/layers/a52bc53a67c1d3d0aa746c8d", .name = "layers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layers\",\"static\":false,\"special\":[],\"type\":\"sequence<XRLayer>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .id = "webref/interface/XRLayer", .kind = .interface, .native_kind = .reference, .idl = "XRLayer", .name = "XRLayer", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRRenderStateInit/dictionary-member/passthroughFullyObscured/c801e295b348df188e7f5171", .name = "passthroughFullyObscured", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"passthroughFullyObscured\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 73, .structural_status = .integrated }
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
