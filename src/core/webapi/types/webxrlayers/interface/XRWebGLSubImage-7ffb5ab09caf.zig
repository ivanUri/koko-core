// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:126
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRWebGLSubImage",
    .name = "XRWebGLSubImage",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 126,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "XRSubImage",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRWebGLSubImage/attribute/colorTexture/9abe264009168e6bc2a5fd47", .name = "colorTexture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colorTexture\",\"static\":false,\"special\":[],\"type\":\"WebGLTexture\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebGLTexture", .kind = .interface, .native_kind = .reference, .idl = "WebGLTexture", .name = "WebGLTexture", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 127, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/colorTextureHeight/96fae102a2ad3e437a0532cb", .name = "colorTextureHeight", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colorTextureHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 133, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/colorTextureWidth/79be8672468281b476750630", .name = "colorTextureWidth", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colorTextureWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 132, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/depthStencilTexture/2d4c11ef92c531601e8ee2f6", .name = "depthStencilTexture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"depthStencilTexture\",\"static\":false,\"special\":[],\"type\":\"WebGLTexture?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebGLTexture", .kind = .interface, .native_kind = .reference, .idl = "WebGLTexture", .name = "WebGLTexture", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 128, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/depthStencilTextureHeight/e6de88d57f43ed91ce14ff43", .name = "depthStencilTextureHeight", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"depthStencilTextureHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 135, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/depthStencilTextureWidth/f8189e42cbbd09752099e198", .name = "depthStencilTextureWidth", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"depthStencilTextureWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 134, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/imageIndex/1db40aab5642250ac218db41", .name = "imageIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"imageIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 131, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLSubImage/attribute/motionVectorTexture/1a5341949456dbd304fabde2", .name = "motionVectorTexture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"motionVectorTexture\",\"static\":false,\"special\":[],\"type\":\"WebGLTexture?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebGLTexture", .kind = .interface, .native_kind = .reference, .idl = "WebGLTexture", .name = "WebGLTexture", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 129, .structural_status = .integrated }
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
