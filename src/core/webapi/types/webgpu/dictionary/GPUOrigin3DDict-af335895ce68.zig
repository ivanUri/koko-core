// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1357
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUOrigin3DDict",
    .name = "GPUOrigin3DDict",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1357,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUOrigin3DDict/dictionary-member/x/6d8bdffa0f7d0f471f7e9994", .name = "x", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 1358, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUOrigin3DDict/dictionary-member/y/8b4210c5a6c0cf57528fe68c", .name = "y", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 1359, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUOrigin3DDict/dictionary-member/z/4db6da08328ea39c6ba21945", .name = "z", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"z\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 1360, .structural_status = .integrated }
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
