// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-depth-sensing.idl:78
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRGPUDepthInformation",
    .name = "XRGPUDepthInformation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-depth-sensing.idl",
    .source_line = 78,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "XRDepthInformation",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRGPUDepthInformation/attribute/texture/c66c64fae4ed5b844324b04d", .name = "texture", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"texture\",\"static\":false,\"special\":[],\"type\":\"GPUTexture\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 79, .structural_status = .integrated },
        structural.Member{ .id = "XRGPUDepthInformation/operation/getViewDescriptor/09d97a3e8393a8a819ce0e76", .name = "getViewDescriptor", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getViewDescriptor\",\"static\":false,\"special\":[],\"type\":\"GPUTextureViewDescriptor\",\"returnType\":\"GPUTextureViewDescriptor\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUTextureViewDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUTextureViewDescriptor", .name = "GPUTextureViewDescriptor", .nullable = false }, .return_type = .{ .id = "webref/dictionary/GPUTextureViewDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUTextureViewDescriptor", .name = "GPUTextureViewDescriptor", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 81, .structural_status = .integrated }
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
