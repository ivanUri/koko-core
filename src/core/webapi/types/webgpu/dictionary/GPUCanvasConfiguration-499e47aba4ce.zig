// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1250
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUCanvasConfiguration",
    .name = "GPUCanvasConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1250,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/alphaMode/2531e65036edadf8f93550e0", .name = "alphaMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alphaMode\",\"static\":false,\"special\":[],\"type\":\"GPUCanvasAlphaMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUCanvasAlphaMode", .kind = .enum, .native_kind = .enum, .idl = "GPUCanvasAlphaMode", .name = "GPUCanvasAlphaMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"opaque\"", .source_file = "webgpu.idl", .source_line = 1257, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/colorSpace/b3a88146d26fa24fe6ab995f", .name = "colorSpace", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpace\",\"static\":false,\"special\":[],\"type\":\"PredefinedColorSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PredefinedColorSpace", .kind = .enum, .native_kind = .enum, .idl = "PredefinedColorSpace", .name = "PredefinedColorSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"srgb\"", .source_file = "webgpu.idl", .source_line = 1255, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/device/cfc0bc052bfe1dbce7d92a91", .name = "device", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"GPUDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/GPUDevice", .kind = .interface, .native_kind = .reference, .idl = "GPUDevice", .name = "GPUDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1251, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1252, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/toneMapping/ed8b958c62df0c881a28a842", .name = "toneMapping", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"toneMapping\",\"static\":false,\"special\":[],\"type\":\"CanvasToneMapping\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/CanvasToneMapping", .kind = .dictionary, .native_kind = .dictionary, .idl = "CanvasToneMapping", .name = "CanvasToneMapping", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 1256, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/usage/7d441eb4e981ff1b915c2dcc", .name = "usage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usage\",\"static\":false,\"special\":[],\"type\":\"GPUTextureUsageFlags\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUTextureUsageFlags", .kind = .typedef, .native_kind = .typedef, .idl = "GPUTextureUsageFlags", .name = "GPUTextureUsageFlags", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 x10", .source_file = "webgpu.idl", .source_line = 1253, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUCanvasConfiguration/dictionary-member/viewFormats/4f06ac17e0b0f2aeaf71b8eb", .name = "viewFormats", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"viewFormats\",\"static\":false,\"special\":[],\"type\":\"sequence<GPUTextureFormat>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webgpu.idl", .source_line = 1254, .structural_status = .integrated }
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
