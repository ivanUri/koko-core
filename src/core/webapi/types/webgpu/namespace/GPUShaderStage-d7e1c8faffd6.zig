// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:515
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/namespace/GPUShaderStage",
    .name = "GPUShaderStage",
    .kind = .namespace,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 515,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "namespace/GPUShaderStage/constant/COMPUTE/85f219b2a302f02df9919034", .name = "COMPUTE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPUTE\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 518, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUShaderStage/constant/FRAGMENT/07ff469a45c1e0f0973d2df8", .name = "FRAGMENT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"FRAGMENT\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 517, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUShaderStage/constant/VERTEX/63784d50ec24ddc16a74588f", .name = "VERTEX", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"VERTEX\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 516, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .namespace,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
