// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:606
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUPipelineLayoutDescriptor",
    .name = "GPUPipelineLayoutDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 606,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "GPUObjectDescriptorBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUPipelineLayoutDescriptor/dictionary-member/bindGroupLayouts/f5b24e4a566f4c9d421083b7", .name = "bindGroupLayouts", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bindGroupLayouts\",\"static\":false,\"special\":[],\"type\":\"sequence<GPUBindGroupLayout?>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUBindGroupLayout", .kind = .interface, .native_kind = .reference, .idl = "GPUBindGroupLayout", .name = "GPUBindGroupLayout", .nullable = true } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 608, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUPipelineLayoutDescriptor/dictionary-member/immediateSize/06cef01b122086732f1077e9", .name = "immediateSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"immediateSize\",\"static\":false,\"special\":[],\"type\":\"GPUSize32\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32", .name = "GPUSize32", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webgpu.idl", .source_line = 609, .structural_status = .integrated }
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
