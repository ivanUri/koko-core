// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:647
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback-interface/XPathNSResolver",
    .name = "XPathNSResolver",
    .kind = .callback_interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 647,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "callback-interface/XPathNSResolver/operation/lookupNamespaceURI/7f79cf1f0bb5c5251222256f", .name = "lookupNamespaceURI", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"lookupNamespaceURI\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":\"DOMString?\",\"arguments\":[{\"type\":\"DOMString?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .arguments = &.{ .{ .name = "prefix", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 648, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .callback_interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
