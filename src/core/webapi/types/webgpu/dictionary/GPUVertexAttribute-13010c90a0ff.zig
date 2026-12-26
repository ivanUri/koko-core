// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:909
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUVertexAttribute",
    .name = "GPUVertexAttribute",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 909,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUVertexAttribute/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"GPUVertexFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/GPUVertexFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUVertexFormat", .name = "GPUVertexFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 910, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUVertexAttribute/dictionary-member/offset/e3fd460ee9f7ad99a96ce598", .name = "offset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"GPUSize64\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize64", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize64", .name = "GPUSize64", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 911, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUVertexAttribute/dictionary-member/shaderLocation/911e705abe522eecf1acdfe4", .name = "shaderLocation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shaderLocation\",\"static\":false,\"special\":[],\"type\":\"GPUIndex32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUIndex32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIndex32", .name = "GPUIndex32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 913, .structural_status = .integrated }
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
