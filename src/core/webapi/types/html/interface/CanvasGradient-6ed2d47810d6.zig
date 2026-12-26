// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1541
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CanvasGradient",
    .name = "CanvasGradient",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1541,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "CanvasGradient/operation/addColorStop/f4cd6966e11a5b7a928d30bb", .name = "addColorStop", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"addColorStop\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"double\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "offset", .type = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "color", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1543, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/canvas/CanvasGradient.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
