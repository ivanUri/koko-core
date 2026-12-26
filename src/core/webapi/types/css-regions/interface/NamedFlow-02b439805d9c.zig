// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-regions.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NamedFlow",
    .name = "NamedFlow",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-regions.idl",
    .source_line = 15,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "NamedFlow/attribute/firstEmptyRegionIndex/f8b8655bc2880e90d30e412e", .name = "firstEmptyRegionIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"firstEmptyRegionIndex\",\"static\":false,\"special\":[],\"type\":\"short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .i16, .idl = "short", .name = "short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 19, .structural_status = .integrated },
        .{ .id = "NamedFlow/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 16, .structural_status = .integrated },
        .{ .id = "NamedFlow/attribute/overset/82753e240f6edf1cbbca1cf6", .name = "overset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"overset\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 17, .structural_status = .integrated },
        .{ .id = "NamedFlow/operation/getContent/e0d912a4729508e5e047bed6", .name = "getContent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getContent\",\"static\":false,\"special\":[],\"type\":\"sequence<Node>\",\"returnType\":\"sequence<Node>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 20, .structural_status = .integrated },
        .{ .id = "NamedFlow/operation/getRegions/b4843ea9fd91e624b639ff71", .name = "getRegions", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getRegions\",\"static\":false,\"special\":[],\"type\":\"sequence<Element>\",\"returnType\":\"sequence<Element>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 18, .structural_status = .integrated },
        .{ .id = "NamedFlow/operation/getRegionsByContent/9adf68a41f0690ce3aa87be6", .name = "getRegionsByContent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getRegionsByContent\",\"static\":false,\"special\":[],\"type\":\"sequence<Element>\",\"returnType\":\"sequence<Element>\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .arguments = &.{ .{ .name = "node", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-regions.idl", .source_line = 21, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
