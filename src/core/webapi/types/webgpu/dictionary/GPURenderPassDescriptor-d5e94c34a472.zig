// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1092
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPURenderPassDescriptor",
    .name = "GPURenderPassDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1092,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/GPURenderPassDescriptor/dictionary-member/colorAttachments/730e40a65091ebb435f0006c", .name = "colorAttachments", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorAttachments\",\"static\":false,\"special\":[],\"type\":\"sequence<GPURenderPassColorAttachment?>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "GPURenderPassColorAttachment", .name = "GPURenderPassColorAttachment", .nullable = true } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1094, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassDescriptor/dictionary-member/depthStencilAttachment/fb7a464e47f5812663051188", .name = "depthStencilAttachment", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthStencilAttachment\",\"static\":false,\"special\":[],\"type\":\"GPURenderPassDepthStencilAttachment\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "GPURenderPassDepthStencilAttachment", .name = "GPURenderPassDepthStencilAttachment", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1095, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassDescriptor/dictionary-member/maxDrawCount/831dc1977668c56b325170ac", .name = "maxDrawCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxDrawCount\",\"static\":false,\"special\":[],\"type\":\"GPUSize64\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize64", .name = "GPUSize64", .nullable = false, .target = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "50000000", .source_file = "webgpu.idl", .source_line = 1098, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassDescriptor/dictionary-member/occlusionQuerySet/04ad0ac1f0d57ba24b43e8bd", .name = "occlusionQuerySet", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"occlusionQuerySet\",\"static\":false,\"special\":[],\"type\":\"GPUQuerySet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "GPUQuerySet", .name = "GPUQuerySet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1096, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassDescriptor/dictionary-member/timestampWrites/06afb7cf2729f2315936abdc", .name = "timestampWrites", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timestampWrites\",\"static\":false,\"special\":[],\"type\":\"GPURenderPassTimestampWrites\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "GPURenderPassTimestampWrites", .name = "GPURenderPassTimestampWrites", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1097, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
