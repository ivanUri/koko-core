// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:563
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUStorageTextureBindingLayout",
    .name = "GPUStorageTextureBindingLayout",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 563,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/GPUStorageTextureBindingLayout/dictionary-member/access/26fc778e50bce0a021207fa8", .name = "access", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"access\",\"static\":false,\"special\":[],\"type\":\"GPUStorageTextureAccess\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUStorageTextureAccess", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUStorageTextureAccess", .name = "GPUStorageTextureAccess", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"write-only\"", .source_file = "webgpu.idl", .source_line = 564, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUStorageTextureBindingLayout/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 565, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUStorageTextureBindingLayout/dictionary-member/viewDimension/a3e51df63031c7bd932fd675", .name = "viewDimension", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"viewDimension\",\"static\":false,\"special\":[],\"type\":\"GPUTextureViewDimension\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureViewDimension", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUTextureViewDimension", .name = "GPUTextureViewDimension", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"2d\"", .source_file = "webgpu.idl", .source_line = 566, .structural_status = .integrated } },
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
