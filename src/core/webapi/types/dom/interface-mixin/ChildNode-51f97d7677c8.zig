// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:144
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/ChildNode",
    .name = "ChildNode",
    .kind = .interface_mixin,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 144,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/ChildNode/operation/after/480e32620e8626f443ef826d", .name = "after", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"after\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"(Node or DOMString)\",\"optional\":false,\"variadic\":true,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "nodes", .type = .{ .id = "union/39377a40829fb7fe2964889a", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = false, .variadic = true, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 146, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ChildNode/operation/before/08b60505efebbb67b22fe1b0", .name = "before", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"before\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"(Node or DOMString)\",\"optional\":false,\"variadic\":true,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "nodes", .type = .{ .id = "union/39377a40829fb7fe2964889a", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = false, .variadic = true, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 145, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ChildNode/operation/remove/acfe40280a28e57c00f51461", .name = "remove", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"remove\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 148, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ChildNode/operation/replaceWith/2eb7410a5fb1c2f742a4a48e", .name = "replaceWith", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"replaceWith\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"(Node or DOMString)\",\"optional\":false,\"variadic\":true,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "nodes", .type = .{ .id = "union/39377a40829fb7fe2964889a", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = false, .variadic = true, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 147, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
