// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:712
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUPrimitiveState",
    .name = "GPUPrimitiveState",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 712,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUPrimitiveState/dictionary-member/cullMode/b80716811116687e7912dec0", .name = "cullMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cullMode\",\"static\":false,\"special\":[],\"type\":\"GPUCullMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUCullMode", .kind = .enum, .native_kind = .enum, .idl = "GPUCullMode", .name = "GPUCullMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "webgpu.idl", .source_line = 716, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUPrimitiveState/dictionary-member/frontFace/d877a155e6fca903ab2cb238", .name = "frontFace", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frontFace\",\"static\":false,\"special\":[],\"type\":\"GPUFrontFace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUFrontFace", .kind = .enum, .native_kind = .enum, .idl = "GPUFrontFace", .name = "GPUFrontFace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"ccw\"", .source_file = "webgpu.idl", .source_line = 715, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUPrimitiveState/dictionary-member/stripIndexFormat/bb0320784397ac0f2961f9ff", .name = "stripIndexFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stripIndexFormat\",\"static\":false,\"special\":[],\"type\":\"GPUIndexFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUIndexFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUIndexFormat", .name = "GPUIndexFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 714, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUPrimitiveState/dictionary-member/topology/a70a7b0482584ce0ee622adb", .name = "topology", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"topology\",\"static\":false,\"special\":[],\"type\":\"GPUPrimitiveTopology\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUPrimitiveTopology", .kind = .enum, .native_kind = .enum, .idl = "GPUPrimitiveTopology", .name = "GPUPrimitiveTopology", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"triangle-list\"", .source_file = "webgpu.idl", .source_line = 713, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUPrimitiveState/dictionary-member/unclippedDepth/37aeb982c806912350f879b8", .name = "unclippedDepth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"unclippedDepth\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 719, .structural_status = .integrated }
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
