// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:264
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/namespace/GPUTextureUsage",
    .name = "GPUTextureUsage",
    .kind = .namespace,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 264,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "namespace/GPUTextureUsage/constant/COPY_DST/b15ae987662f37df7aab288c", .name = "COPY_DST", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COPY_DST\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 266, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUTextureUsage/constant/COPY_SRC/e4ffe21855ce39a5bd9e5401", .name = "COPY_SRC", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COPY_SRC\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 265, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUTextureUsage/constant/RENDER_ATTACHMENT/d6cf676e363f249a92d780c6", .name = "RENDER_ATTACHMENT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"RENDER_ATTACHMENT\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 269, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUTextureUsage/constant/STORAGE_BINDING/456170bc12fc44b0a094391e", .name = "STORAGE_BINDING", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"STORAGE_BINDING\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 268, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUTextureUsage/constant/TEXTURE_BINDING/c2a3203326715d6e414eb31b", .name = "TEXTURE_BINDING", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TEXTURE_BINDING\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 267, .structural_status = .integrated },
        structural.Member{ .id = "namespace/GPUTextureUsage/constant/TRANSIENT_ATTACHMENT/4f8322fca96cf09c5c9f3509", .name = "TRANSIENT_ATTACHMENT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TRANSIENT_ATTACHMENT\",\"static\":false,\"special\":[],\"type\":\"GPUFlagsConstant\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUFlagsConstant", .kind = .typedef, .native_kind = .typedef, .idl = "GPUFlagsConstant", .name = "GPUFlagsConstant", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 270, .structural_status = .integrated }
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
