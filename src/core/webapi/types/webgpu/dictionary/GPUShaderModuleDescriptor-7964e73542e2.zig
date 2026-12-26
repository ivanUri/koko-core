// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:618
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUShaderModuleDescriptor",
    .name = "GPUShaderModuleDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 618,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUShaderModuleDescriptor/dictionary-member/code/b059749765b6e83113ea1ec3", .name = "code", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 620, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUShaderModuleDescriptor/dictionary-member/compilationHints/f400d638a07ba9cc03bb82a8", .name = "compilationHints", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"compilationHints\",\"static\":false,\"special\":[],\"type\":\"sequence<GPUShaderModuleCompilationHint>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/GPUShaderModuleCompilationHint", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUShaderModuleCompilationHint", .name = "GPUShaderModuleCompilationHint", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webgpu.idl", .source_line = 621, .structural_status = .integrated }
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
