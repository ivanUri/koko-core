// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:100
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CaretPosition",
    .name = "CaretPosition",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 100,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CaretPosition/attribute/offset/23761040cf6bf8d5dae5e2cc", .name = "offset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom-view.idl", .source_line = 102, .structural_status = .integrated },
        structural.Member{ .id = "CaretPosition/attribute/offsetNode/91c53e51a1598897a3eda754", .name = "offsetNode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"offsetNode\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom-view.idl", .source_line = 101, .structural_status = .integrated },
        structural.Member{ .id = "CaretPosition/operation/getClientRect/fda6f77b6368062e07276edc", .name = "getClientRect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getClientRect\",\"static\":false,\"special\":[],\"type\":\"DOMRect?\",\"returnType\":\"DOMRect?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = true }, .return_type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "cssom-view.idl", .source_line = 103, .structural_status = .integrated }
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
