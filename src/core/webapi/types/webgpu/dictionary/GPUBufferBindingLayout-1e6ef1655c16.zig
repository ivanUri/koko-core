// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:527
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUBufferBindingLayout",
    .name = "GPUBufferBindingLayout",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 527,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUBufferBindingLayout/dictionary-member/hasDynamicOffset/6364ae4769eff6f834cb4077", .name = "hasDynamicOffset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hasDynamicOffset\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webgpu.idl", .source_line = 529, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBufferBindingLayout/dictionary-member/minBindingSize/196e0f1232c1ca018f1be855", .name = "minBindingSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"minBindingSize\",\"static\":false,\"special\":[],\"type\":\"GPUSize64\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize64", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize64", .name = "GPUSize64", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 530, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUBufferBindingLayout/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"GPUBufferBindingType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUBufferBindingType", .kind = .enum, .native_kind = .enum, .idl = "GPUBufferBindingType", .name = "GPUBufferBindingType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"uniform\"", .source_file = "webgpu.idl", .source_line = 528, .structural_status = .integrated }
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
