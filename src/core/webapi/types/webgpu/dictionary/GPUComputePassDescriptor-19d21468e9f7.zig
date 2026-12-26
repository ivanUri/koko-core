// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1057
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUComputePassDescriptor",
    .name = "GPUComputePassDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1057,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/GPUComputePassDescriptor/dictionary-member/timestampWrites/06afb7cf2729f2315936abdc", .name = "timestampWrites", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timestampWrites\",\"static\":false,\"special\":[],\"type\":\"GPUComputePassTimestampWrites\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUComputePassTimestampWrites", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUComputePassTimestampWrites", .name = "GPUComputePassTimestampWrites", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1059, .structural_status = .integrated }},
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
