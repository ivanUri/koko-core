// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:752
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUColorTargetState",
    .name = "GPUColorTargetState",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 752,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUColorTargetState/dictionary-member/blend/80daca54e85cb2ab13354b62", .name = "blend", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blend\",\"static\":false,\"special\":[],\"type\":\"GPUBlendState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUBlendState", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUBlendState", .name = "GPUBlendState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 755, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUColorTargetState/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 753, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUColorTargetState/dictionary-member/writeMask/5df5963e6030a364447c2994", .name = "writeMask", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"writeMask\",\"static\":false,\"special\":[],\"type\":\"GPUColorWriteFlags\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUColorWriteFlags", .kind = .typedef, .native_kind = .typedef, .idl = "GPUColorWriteFlags", .name = "GPUColorWriteFlags", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 xF", .source_file = "webgpu.idl", .source_line = 756, .structural_status = .integrated }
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
