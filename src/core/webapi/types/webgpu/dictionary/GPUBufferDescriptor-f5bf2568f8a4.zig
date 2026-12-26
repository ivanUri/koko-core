// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:197
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUBufferDescriptor",
    .name = "GPUBufferDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 197,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/GPUBufferDescriptor/dictionary-member/mappedAtCreation/4cff2d14a1ff343146cf123e", .name = "mappedAtCreation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mappedAtCreation\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 201, .structural_status = .integrated },
        .{ .id = "dictionary/GPUBufferDescriptor/dictionary-member/size/49833f612d8124caa34e4e64", .name = "size", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"GPUSize64\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize64", .name = "GPUSize64", .nullable = false, .target = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 199, .structural_status = .integrated },
        .{ .id = "dictionary/GPUBufferDescriptor/dictionary-member/usage/7d441eb4e981ff1b915c2dcc", .name = "usage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usage\",\"static\":false,\"special\":[],\"type\":\"GPUBufferUsageFlags\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GPUBufferUsageFlags", .name = "GPUBufferUsageFlags", .nullable = false, .target = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 200, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
