// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLFormControlsCollection",
    .name = "HTMLFormControlsCollection",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 18,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLCollection",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "HTMLFormControlsCollection/operation/namedItem/91b65dbbbdbac4e5f766ebff", .name = "namedItem", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"(RadioNodeList or Element)?\",\"returnType\":\"(RadioNodeList or Element)?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "RadioNodeList", .name = "RadioNodeList", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "RadioNodeList", .name = "RadioNodeList", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .arguments = &.{ .{ .name = "name", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/collections/HTMLFormControlsCollection.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
