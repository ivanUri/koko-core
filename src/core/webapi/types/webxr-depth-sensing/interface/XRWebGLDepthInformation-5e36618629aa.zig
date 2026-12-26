// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-depth-sensing.idl:66
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRWebGLDepthInformation",
    .name = "XRWebGLDepthInformation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-depth-sensing.idl",
    .source_line = 66,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "XRDepthInformation",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRWebGLDepthInformation/attribute/imageIndex/1db40aab5642250ac218db41", .name = "imageIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"imageIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 70, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLDepthInformation/attribute/texture/c66c64fae4ed5b844324b04d", .name = "texture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"texture\",\"static\":false,\"special\":[],\"type\":\"WebGLTexture\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebGLTexture", .kind = .interface, .native_kind = .reference, .idl = "WebGLTexture", .name = "WebGLTexture", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "XRWebGLDepthInformation/attribute/textureType/fc69792c8b3f467d43b6fd5b", .name = "textureType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"textureType\",\"static\":false,\"special\":[],\"type\":\"XRTextureType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRTextureType", .kind = .enum, .native_kind = .enum, .idl = "XRTextureType", .name = "XRTextureType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 69, .structural_status = .integrated }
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
