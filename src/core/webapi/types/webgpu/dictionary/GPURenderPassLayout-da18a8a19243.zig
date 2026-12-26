// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1135
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPURenderPassLayout",
    .name = "GPURenderPassLayout",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1135,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPURenderPassLayout/dictionary-member/colorFormats/59eb65ead66a9adca25a1589", .name = "colorFormats", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorFormats\",\"static\":false,\"special\":[],\"type\":\"sequence<GPUTextureFormat?>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = true } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1137, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURenderPassLayout/dictionary-member/depthStencilFormat/c819f2fc1b8f00fb5a239f5f", .name = "depthStencilFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthStencilFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1138, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURenderPassLayout/dictionary-member/sampleCount/a57fb0bccb77120dcf70570c", .name = "sampleCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleCount\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webgpu.idl", .source_line = 1139, .structural_status = .integrated }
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
