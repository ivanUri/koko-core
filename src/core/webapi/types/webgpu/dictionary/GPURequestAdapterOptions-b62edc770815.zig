// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:116
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPURequestAdapterOptions",
    .name = "GPURequestAdapterOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 116,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPURequestAdapterOptions/dictionary-member/featureLevel/6e2102e7c438db11b0118fd6", .name = "featureLevel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"featureLevel\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"core\"", .source_file = "webgpu.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURequestAdapterOptions/dictionary-member/forceFallbackAdapter/83b765cc62895dd9e8afd812", .name = "forceFallbackAdapter", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"forceFallbackAdapter\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 119, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURequestAdapterOptions/dictionary-member/powerPreference/d3f52b37eb59c20924e0ca3e", .name = "powerPreference", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"powerPreference\",\"static\":false,\"special\":[],\"type\":\"GPUPowerPreference\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUPowerPreference", .kind = .enum, .native_kind = .enum, .idl = "GPUPowerPreference", .name = "GPUPowerPreference", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 118, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPURequestAdapterOptions/dictionary-member/xrCompatible/8b9063a363a3687681805593", .name = "xrCompatible", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"xrCompatible\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 120, .structural_status = .integrated }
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
