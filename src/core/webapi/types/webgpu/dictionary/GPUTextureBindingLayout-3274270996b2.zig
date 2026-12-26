// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:551
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUTextureBindingLayout",
    .name = "GPUTextureBindingLayout",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 551,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUTextureBindingLayout/dictionary-member/multisampled/bfe11c7a45618c9d1ec37fc4", .name = "multisampled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"multisampled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 554, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTextureBindingLayout/dictionary-member/sampleType/9922fdb8f93d2c4025b1db11", .name = "sampleType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleType\",\"static\":false,\"special\":[],\"type\":\"GPUTextureSampleType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureSampleType", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureSampleType", .name = "GPUTextureSampleType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"float\"", .source_file = "webgpu.idl", .source_line = 552, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTextureBindingLayout/dictionary-member/viewDimension/a3e51df63031c7bd932fd675", .name = "viewDimension", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"viewDimension\",\"static\":false,\"special\":[],\"type\":\"GPUTextureViewDimension\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureViewDimension", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureViewDimension", .name = "GPUTextureViewDimension", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"2d\"", .source_file = "webgpu.idl", .source_line = 553, .structural_status = .integrated }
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
