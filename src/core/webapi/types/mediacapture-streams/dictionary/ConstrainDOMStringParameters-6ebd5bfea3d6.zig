// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:237
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ConstrainDOMStringParameters",
    .name = "ConstrainDOMStringParameters",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 237,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/ConstrainDOMStringParameters/operation/anonymous/17bc02bc081595bf6da36f01", .name = "", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(DOMString or sequence<DOMString>)\",\"returnType\":\"(DOMString or sequence<DOMString>)\",\"arguments\":[{\"type\":\"DOMString or sequence<DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{ .{ .name = ">", .type = .{ .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<DOMString", .name = "DOMString or sequence<DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 238, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
