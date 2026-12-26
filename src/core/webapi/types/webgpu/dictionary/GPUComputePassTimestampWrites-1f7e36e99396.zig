// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1051
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUComputePassTimestampWrites",
    .name = "GPUComputePassTimestampWrites",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1051,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUComputePassTimestampWrites/dictionary-member/beginningOfPassWriteIndex/b6fd3e3f91435465c3ec6958", .name = "beginningOfPassWriteIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"beginningOfPassWriteIndex\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1053, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUComputePassTimestampWrites/dictionary-member/endOfPassWriteIndex/f61be38115661ec4fbe046ce", .name = "endOfPassWriteIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"endOfPassWriteIndex\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1054, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUComputePassTimestampWrites/dictionary-member/querySet/3ddf7b6c80ccbb5aa6f03e1f", .name = "querySet", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"querySet\",\"static\":false,\"special\":[],\"type\":\"GPUQuerySet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/GPUQuerySet", .kind = .interface, .native_kind = .reference, .idl = "GPUQuerySet", .name = "GPUQuerySet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1052, .structural_status = .integrated }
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
