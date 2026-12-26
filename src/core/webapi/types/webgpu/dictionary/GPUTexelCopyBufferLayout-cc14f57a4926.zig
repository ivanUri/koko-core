// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:916
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUTexelCopyBufferLayout",
    .name = "GPUTexelCopyBufferLayout",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 916,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUTexelCopyBufferLayout/dictionary-member/bytesPerRow/01579607ba4fa5a73b2e34fe", .name = "bytesPerRow", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesPerRow\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 918, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTexelCopyBufferLayout/dictionary-member/offset/e3fd460ee9f7ad99a96ce598", .name = "offset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"GPUSize64\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize64", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize64", .name = "GPUSize64", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 917, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUTexelCopyBufferLayout/dictionary-member/rowsPerImage/ff88df63bd22c168fb56be3c", .name = "rowsPerImage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rowsPerImage\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 919, .structural_status = .integrated }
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
