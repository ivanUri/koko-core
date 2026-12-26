// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:703
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPURenderPipelineDescriptor",
    .name = "GPURenderPipelineDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 703,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUPipelineDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPURenderPipelineDescriptor/dictionary-member/depthStencil/c34c0623528a0750c68330b7", .name = "depthStencil", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthStencil\",\"static\":false,\"special\":[],\"type\":\"GPUDepthStencilState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUDepthStencilState", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUDepthStencilState", .name = "GPUDepthStencilState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 707, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURenderPipelineDescriptor/dictionary-member/fragment/55607e6e52ac3a58823172ca", .name = "fragment", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fragment\",\"static\":false,\"special\":[],\"type\":\"GPUFragmentState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUFragmentState", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUFragmentState", .name = "GPUFragmentState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 709, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURenderPipelineDescriptor/dictionary-member/multisample/6366d6eab04eb12c47267f0f", .name = "multisample", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"multisample\",\"static\":false,\"special\":[],\"type\":\"GPUMultisampleState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUMultisampleState", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUMultisampleState", .name = "GPUMultisampleState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 708, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURenderPipelineDescriptor/dictionary-member/primitive/bd5cdfe8a95ac1be26ab289f", .name = "primitive", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"primitive\",\"static\":false,\"special\":[],\"type\":\"GPUPrimitiveState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUPrimitiveState", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUPrimitiveState", .name = "GPUPrimitiveState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 706, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURenderPipelineDescriptor/dictionary-member/vertex/124490eb5d331f82f18cc348", .name = "vertex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"vertex\",\"static\":false,\"special\":[],\"type\":\"GPUVertexState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/GPUVertexState", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUVertexState", .name = "GPUVertexState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 705, .structural_status = .integrated }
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
