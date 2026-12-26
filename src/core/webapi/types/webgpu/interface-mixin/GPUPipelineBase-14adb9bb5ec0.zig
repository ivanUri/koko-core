// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:674
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/GPUPipelineBase",
    .name = "GPUPipelineBase",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 674,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/GPUPipelineBase/operation/getBindGroupLayout/dd75f48b5aea2e56590ac1f5", .name = "getBindGroupLayout", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getBindGroupLayout\",\"static\":false,\"special\":[],\"type\":\"GPUBindGroupLayout\",\"returnType\":\"GPUBindGroupLayout\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUBindGroupLayout", .kind = .interface, .native_kind = .reference, .idl = "GPUBindGroupLayout", .name = "GPUBindGroupLayout", .nullable = false }, .return_type = .{ .id = "webref/interface/GPUBindGroupLayout", .kind = .interface, .native_kind = .reference, .idl = "GPUBindGroupLayout", .name = "GPUBindGroupLayout", .nullable = false }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 675, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
