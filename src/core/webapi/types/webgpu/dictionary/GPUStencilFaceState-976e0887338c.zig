// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:825
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUStencilFaceState",
    .name = "GPUStencilFaceState",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 825,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/GPUStencilFaceState/dictionary-member/compare/07687aedca3ef0508d4341b8", .name = "compare", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"compare\",\"static\":false,\"special\":[],\"type\":\"GPUCompareFunction\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUCompareFunction", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUCompareFunction", .name = "GPUCompareFunction", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"always\"", .source_file = "webgpu.idl", .source_line = 826, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUStencilFaceState/dictionary-member/depthFailOp/dc02ae36b0133f242c17f832", .name = "depthFailOp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthFailOp\",\"static\":false,\"special\":[],\"type\":\"GPUStencilOperation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUStencilOperation", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUStencilOperation", .name = "GPUStencilOperation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"keep\"", .source_file = "webgpu.idl", .source_line = 828, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUStencilFaceState/dictionary-member/failOp/0d9be1cbfe7ac4a2f14c71e6", .name = "failOp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"failOp\",\"static\":false,\"special\":[],\"type\":\"GPUStencilOperation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUStencilOperation", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUStencilOperation", .name = "GPUStencilOperation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"keep\"", .source_file = "webgpu.idl", .source_line = 827, .structural_status = .integrated }, structural.Member{ .id = "dictionary/GPUStencilFaceState/dictionary-member/passOp/ba546fa6b70d658695d94eeb", .name = "passOp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"passOp\",\"static\":false,\"special\":[],\"type\":\"GPUStencilOperation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUStencilOperation", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUStencilOperation", .name = "GPUStencilOperation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"keep\"", .source_file = "webgpu.idl", .source_line = 829, .structural_status = .integrated } },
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
