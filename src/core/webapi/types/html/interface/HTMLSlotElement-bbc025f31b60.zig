// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1295
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLSlotElement",
    .name = "HTMLSlotElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1295,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "HTMLSlotElement/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1298, .structural_status = .integrated },
        .{ .id = "HTMLSlotElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1296, .structural_status = .integrated },
        .{ .id = "HTMLSlotElement/operation/assign/387c2392fc85a969a569f0e2", .name = "assign", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"assign\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"(Element or Text)\",\"optional\":false,\"variadic\":true,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "nodes", .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Text", .name = "Text", .nullable = false } } }, .optional = false, .variadic = true, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1301, .structural_status = .integrated },
        .{ .id = "HTMLSlotElement/operation/assignedElements/76733075610517d2b4b65797", .name = "assignedElements", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"assignedElements\",\"static\":false,\"special\":[],\"type\":\"sequence<Element>\",\"returnType\":\"sequence<Element>\",\"arguments\":[{\"type\":\"AssignedNodesOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "AssignedNodesOptions", .name = "AssignedNodesOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1300, .structural_status = .integrated },
        .{ .id = "HTMLSlotElement/operation/assignedNodes/0776c74ca25efce1b4984fcb", .name = "assignedNodes", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"assignedNodes\",\"static\":false,\"special\":[],\"type\":\"sequence<Node>\",\"returnType\":\"sequence<Node>\",\"arguments\":[{\"type\":\"AssignedNodesOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "AssignedNodesOptions", .name = "AssignedNodesOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1299, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/html/Slot.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
