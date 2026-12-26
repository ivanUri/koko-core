// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:8
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLAllCollection",
    .name = "HTMLAllCollection",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 8,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "HTMLAllCollection/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 9, .structural_status = .integrated },
        .{ .id = "HTMLAllCollection/operation/Element/798204007153a65af562c2af", .name = "Element", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"Element\",\"static\":false,\"special\":[\"getter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 10, .structural_status = .integrated },
        .{ .id = "HTMLAllCollection/operation/item/37a7c57a64d907c39dd6db1a", .name = "item", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[],\"type\":\"(HTMLCollection or Element)?\",\"returnType\":\"(HTMLCollection or Element)?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "HTMLCollection", .name = "HTMLCollection", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "HTMLCollection", .name = "HTMLCollection", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .arguments = &.{ .{ .name = "nameOrIndex", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 12, .structural_status = .integrated },
        .{ .id = "HTMLAllCollection/operation/namedItem/91b65dbbbdbac4e5f766ebff", .name = "namedItem", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"(HTMLCollection or Element)?\",\"returnType\":\"(HTMLCollection or Element)?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "HTMLCollection", .name = "HTMLCollection", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "HTMLCollection", .name = "HTMLCollection", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .arguments = &.{ .{ .name = "name", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 11, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/collections/HTMLAllCollection.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
