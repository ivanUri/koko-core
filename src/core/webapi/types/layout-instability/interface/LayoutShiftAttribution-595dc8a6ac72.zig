// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: layout-instability.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LayoutShiftAttribution",
    .name = "LayoutShiftAttribution",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "layout-instability.idl",
    .source_line = 16,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LayoutShiftAttribution/attribute/currentRect/dba45d3a746140472e3b2e0d", .name = "currentRect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"currentRect\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "layout-instability.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "LayoutShiftAttribution/attribute/node/e2750314ab743244dcf0c071", .name = "node", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"node\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "layout-instability.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "LayoutShiftAttribution/attribute/previousRect/dd8ab0323ce95e17c03c355c", .name = "previousRect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"previousRect\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "layout-instability.idl", .source_line = 18, .structural_status = .integrated }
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
