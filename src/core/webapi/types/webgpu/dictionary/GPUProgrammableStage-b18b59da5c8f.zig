// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:678
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUProgrammableStage",
    .name = "GPUProgrammableStage",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 678,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUProgrammableStage/dictionary-member/constants/bc535530a462537d09bbf8a3", .name = "constants", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"constants\",\"static\":false,\"special\":[],\"type\":\"record<USVString,GPUPipelineConstantValue>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .{ .id = "webref/typedef/GPUPipelineConstantValue", .kind = .typedef, .native_kind = .typedef, .idl = "GPUPipelineConstantValue", .name = "GPUPipelineConstantValue", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 681, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUProgrammableStage/dictionary-member/entryPoint/e2d9ec3b07030b1b8ed1fc3a", .name = "entryPoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"entryPoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 680, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUProgrammableStage/dictionary-member/module/bfda118e01d263b03390d74e", .name = "module", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"module\",\"static\":false,\"special\":[],\"type\":\"GPUShaderModule\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/GPUShaderModule", .kind = .interface, .native_kind = .reference, .idl = "GPUShaderModule", .name = "GPUShaderModule", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 679, .structural_status = .integrated }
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
