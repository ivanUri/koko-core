// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:624
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUShaderModuleCompilationHint",
    .name = "GPUShaderModuleCompilationHint",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 624,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/GPUShaderModuleCompilationHint/dictionary-member/entryPoint/e2d9ec3b07030b1b8ed1fc3a", .name = "entryPoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"entryPoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 625, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUShaderModuleCompilationHint/operation/anonymous/9ac35cd22a6948a7b452bd88", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(GPUPipelineLayout or GPUAutoLayoutMode)\",\"returnType\":\"(GPUPipelineLayout or GPUAutoLayoutMode)\",\"arguments\":[{\"type\":\"GPUPipelineLayout or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/927c832d54d939ab6f46ea04", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUPipelineLayout", .kind = .interface, .native_kind = .reference, .idl = "GPUPipelineLayout", .name = "GPUPipelineLayout", .nullable = false }, .{ .id = "webref/enum/GPUAutoLayoutMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUAutoLayoutMode", .name = "GPUAutoLayoutMode", .nullable = false } } }, .return_type = .{ .id = "union/21e093fba7750ca8b3a3e775", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUPipelineLayout", .kind = .interface, .native_kind = .reference, .idl = "GPUPipelineLayout", .name = "GPUPipelineLayout", .nullable = false }, .{ .id = "webref/enum/GPUAutoLayoutMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUAutoLayoutMode", .name = "GPUAutoLayoutMode", .nullable = false } } }, .arguments = &.{.{ .name = "GPUAutoLayoutMode", .type = .{ .id = "external/GPUPipelineLayout or", .kind = .external, .native_kind = .reference, .idl = "GPUPipelineLayout or", .name = "GPUPipelineLayout or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "webgpu.idl", .source_line = 626, .structural_status = .integrated } },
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
