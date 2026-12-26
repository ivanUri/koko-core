// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:120
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MLOperand",
    .name = "MLOperand",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 120,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "MLOperand/attribute/dataType/6d119d440608d6dd9b2a1a83", .name = "dataType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dataType\",\"static\":false,\"special\":[],\"type\":\"MLOperandDataType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLOperandDataType", .kind = .@"enum", .native_kind = .@"enum", .idl = "MLOperandDataType", .name = "MLOperandDataType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 121, .structural_status = .integrated }, structural.Member{ .id = "MLOperand/attribute/shape/30f67b6049ff68df940a85ab", .name = "shape", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shape\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 122, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
