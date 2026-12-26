// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:903
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUVertexBufferLayout",
    .name = "GPUVertexBufferLayout",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 903,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUVertexBufferLayout/dictionary-member/arrayStride/c09128885241604a502cfe65", .name = "arrayStride", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"arrayStride\",\"static\":false,\"special\":[],\"type\":\"GPUSize64\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize64", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize64", .name = "GPUSize64", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 904, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUVertexBufferLayout/dictionary-member/attributes/b8c51bc8c6400967a224499b", .name = "attributes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attributes\",\"static\":false,\"special\":[],\"type\":\"sequence<GPUVertexAttribute>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/GPUVertexAttribute", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUVertexAttribute", .name = "GPUVertexAttribute", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 906, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUVertexBufferLayout/dictionary-member/stepMode/edf1ab8ae44d0567ccf6e54a", .name = "stepMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stepMode\",\"static\":false,\"special\":[],\"type\":\"GPUVertexStepMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUVertexStepMode", .kind = .enum, .native_kind = .enum, .idl = "GPUVertexStepMode", .name = "GPUVertexStepMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"vertex\"", .source_file = "webgpu.idl", .source_line = 905, .structural_status = .integrated }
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
