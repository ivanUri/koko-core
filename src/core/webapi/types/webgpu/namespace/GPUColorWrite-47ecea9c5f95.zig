// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:766
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/namespace/GPUColorWrite",
    .name = "GPUColorWrite",
    .kind = .namespace,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 766,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "namespace/GPUColorWrite/constant/ALL/d1fb33829f9c082c45a8b1bd", .name = "ALL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"ALL\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 771, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUColorWrite/constant/ALPHA/2713b8b80f45ea03276c4ba8", .name = "ALPHA", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"ALPHA\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 770, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUColorWrite/constant/BLUE/de989fd2504d47359d18e9b6", .name = "BLUE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"BLUE\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 769, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUColorWrite/constant/GREEN/a37e29058263b4f91e6fab0e", .name = "GREEN", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"GREEN\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 768, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUColorWrite/constant/RED/eef985744c2670e2ba1259bf", .name = "RED", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"RED\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 767, .structural_status = .integrated }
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
