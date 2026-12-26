// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:590
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUBindGroupEntry",
    .name = "GPUBindGroupEntry",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 590,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/GPUBindGroupEntry/dictionary-member/binding/6ac5ca1437bb70efb6f3ba15", .name = "binding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"binding\",\"static\":false,\"special\":[],\"type\":\"GPUIndex32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUIndex32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIndex32", .name = "GPUIndex32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 591, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUBindGroupEntry/dictionary-member/resource/4d3d0187acfc7183c7ac43b4", .name = "resource", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resource\",\"static\":false,\"special\":[],\"type\":\"GPUBindingResource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUBindingResource", .kind = .typedef, .native_kind = .typedef, .idl = "GPUBindingResource", .name = "GPUBindingResource", .nullable = false, .target = &.{ .id = "union/6f7a3e45220b8ecc17fce885", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 592, .structural_status = .integrated } },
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
