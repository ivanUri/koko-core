// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:221
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/namespace/GPUMapMode",
    .name = "GPUMapMode",
    .kind = .namespace,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 221,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "namespace/GPUMapMode/constant/READ/7c197b2a2d5c0d7b5bf04386", .name = "READ", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"READ\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 222, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUMapMode/constant/WRITE/ae55ad9fb689af340ba8ba2c", .name = "WRITE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"WRITE\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 223, .structural_status = .integrated }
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
