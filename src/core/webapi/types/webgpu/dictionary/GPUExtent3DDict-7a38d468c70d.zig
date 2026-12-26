// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1364
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPUExtent3DDict",
    .name = "GPUExtent3DDict",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1364,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GPUExtent3DDict/dictionary-member/depthOrArrayLayers/12667574d8687ad85c8114f7", .name = "depthOrArrayLayers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthOrArrayLayers\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webgpu.idl", .source_line = 1367, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUExtent3DDict/dictionary-member/height/a7cc8420b1a8ec2a89410e71", .name = "height", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webgpu.idl", .source_line = 1366, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GPUExtent3DDict/dictionary-member/width/a57400e53df25c420a1c6cfb", .name = "width", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/GPUIntegerCoordinate", .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = &.{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1365, .structural_status = .integrated }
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
