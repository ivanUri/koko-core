// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:774
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUBlendComponent",
    .name = "GPUBlendComponent",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 774,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/GPUBlendComponent/dictionary-member/dstFactor/bb89473e9138bad65f01cbe1", .name = "dstFactor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dstFactor\",\"static\":false,\"special\":[],\"type\":\"GPUBlendFactor\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUBlendFactor", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUBlendFactor", .name = "GPUBlendFactor", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"zero\"", .source_file = "webgpu.idl", .source_line = 777, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUBlendComponent/dictionary-member/operation/9e50fa21d0e360543be1f836", .name = "operation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"operation\",\"static\":false,\"special\":[],\"type\":\"GPUBlendOperation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUBlendOperation", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUBlendOperation", .name = "GPUBlendOperation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"add\"", .source_file = "webgpu.idl", .source_line = 775, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUBlendComponent/dictionary-member/srcFactor/841beaeeeb9cab1de9089aeb", .name = "srcFactor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"srcFactor\",\"static\":false,\"special\":[],\"type\":\"GPUBlendFactor\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUBlendFactor", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUBlendFactor", .name = "GPUBlendFactor", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"one\"", .source_file = "webgpu.idl", .source_line = 776, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
