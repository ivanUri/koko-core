// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:106
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/NonElementParentNode",
    .name = "NonElementParentNode",
    .kind = .interface_mixin,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 106,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "interface-mixin/NonElementParentNode/operation/getElementById/c8b112996b7a388307f39bd2", .name = "getElementById", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getElementById\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":\"Element?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .arguments = &.{ .{ .name = "elementId", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 107, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
