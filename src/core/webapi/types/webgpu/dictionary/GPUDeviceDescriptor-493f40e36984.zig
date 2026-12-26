// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:137
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUDeviceDescriptor",
    .name = "GPUDeviceDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 137,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUDeviceDescriptor/dictionary-member/defaultQueue/2926c6d3c78c985cb55799bf", .name = "defaultQueue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"defaultQueue\",\"static\":false,\"special\":[],\"type\":\"GPUQueueDescriptor\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUQueueDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUQueueDescriptor", .name = "GPUQueueDescriptor", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 141, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUDeviceDescriptor/dictionary-member/requiredFeatures/c1fb204120c5753f16c0ad57", .name = "requiredFeatures", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requiredFeatures\",\"static\":false,\"special\":[],\"type\":\"sequence<GPUFeatureName>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/GPUFeatureName", .kind = .enum, .native_kind = .enum, .idl = "GPUFeatureName", .name = "GPUFeatureName", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webgpu.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUDeviceDescriptor/unknown/}/0444c054dd65d16614d02a6e", .name = "requiredLimits", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requiredLimits\",\"static\":false,\"special\":[],\"type\":\"record<DOMString,(GPUSize64 or undefined)>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "union/c942da5bc2a0da01c4cfdd00", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "webgpu.idl", .source_line = 140, .structural_status = .integrated }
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
