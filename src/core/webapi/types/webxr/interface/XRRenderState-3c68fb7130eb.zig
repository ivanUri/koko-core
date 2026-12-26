// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:79
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRRenderState",
    .name = "XRRenderState",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 79,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRRenderState/attribute/baseLayer/c4eb15021afd388a8b04c653", .name = "baseLayer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"baseLayer\",\"static\":false,\"special\":[],\"type\":\"XRWebGLLayer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRWebGLLayer", .kind = .interface, .native_kind = .reference, .idl = "XRWebGLLayer", .name = "XRWebGLLayer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "XRRenderState/attribute/depthFar/f4e38ba8d5001a7f72f69f18", .name = "depthFar", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"depthFar\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "XRRenderState/attribute/depthNear/d390e11c4bc07834adc415ee", .name = "depthNear", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"depthNear\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 80, .structural_status = .integrated },
        structural.Member{ .id = "XRRenderState/attribute/inlineVerticalFieldOfView/27f8d6fffb97b447985c759c", .name = "inlineVerticalFieldOfView", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inlineVerticalFieldOfView\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "XRRenderState/attribute/layers/a3692fc37e50526fd472b6e9", .name = "layers", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"layers\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<XRLayer>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/XRLayer", .kind = .interface, .native_kind = .reference, .idl = "XRLayer", .name = "XRLayer", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 260, .structural_status = .integrated },
        structural.Member{ .id = "XRRenderState/attribute/passthroughFullyObscured/01e2a54f0a629ca8e7998b3c", .name = "passthroughFullyObscured", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"passthroughFullyObscured\",\"static\":false,\"special\":[],\"type\":\"boolean?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 82, .structural_status = .integrated }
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
