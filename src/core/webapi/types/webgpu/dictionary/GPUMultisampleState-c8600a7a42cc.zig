// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:741
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUMultisampleState",
    .name = "GPUMultisampleState",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 741,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUMultisampleState/dictionary-member/alphaToCoverageEnabled/06e2e85b521511cded19fa8c", .name = "alphaToCoverageEnabled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alphaToCoverageEnabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 744, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUMultisampleState/dictionary-member/count/11acc1de3c3eb903bc80b70e", .name = "count", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"count\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webgpu.idl", .source_line = 742, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUMultisampleState/dictionary-member/mask/9bdc335aa9b328ef36f63615", .name = "mask", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mask\",\"static\":false,\"special\":[],\"type\":\"GPUSampleMask\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSampleMask", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSampleMask", .name = "GPUSampleMask", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 xFFFFFFFF", .source_file = "webgpu.idl", .source_line = 743, .structural_status = .integrated }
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
