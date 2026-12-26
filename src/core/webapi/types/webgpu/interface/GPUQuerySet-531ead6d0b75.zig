// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1215
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPUQuerySet",
    .name = "GPUQuerySet",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1215,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GPUQuerySet/attribute/count/8b72b3e11c37ed2f594014ed", .name = "count", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"count\",\"static\":false,\"special\":[],\"type\":\"GPUSize32Out\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUSize32Out", .kind = .typedef, .native_kind = .typedef, .idl = "GPUSize32Out", .name = "GPUSize32Out", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1219, .structural_status = .integrated },
        structural.Member{ .id = "GPUQuerySet/attribute/label/62b25ff41e7d5e22befa3923", .name = "label", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "GPUQuerySet/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"GPUQueryType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUQueryType", .kind = .enum, .native_kind = .enum, .idl = "GPUQueryType", .name = "GPUQueryType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1218, .structural_status = .integrated },
        structural.Member{ .id = "GPUQuerySet/operation/destroy/9c52810f9a18386a3e9cdc51", .name = "destroy", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"destroy\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1216, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
