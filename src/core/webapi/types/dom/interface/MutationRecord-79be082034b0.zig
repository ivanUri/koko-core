// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:196
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MutationRecord",
    .name = "MutationRecord",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 196,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MutationRecord/attribute/addedNodes/e665f5541005ebedb648fa2c", .name = "addedNodes", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"addedNodes\",\"static\":false,\"special\":[],\"type\":\"NodeList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NodeList", .kind = .interface, .native_kind = .reference, .idl = "NodeList", .name = "NodeList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 199, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/attributeName/fe374053c0123655fa5415dd", .name = "attributeName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"attributeName\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 203, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/attributeNamespace/4b315de070bb34d1a59d199d", .name = "attributeNamespace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"attributeNamespace\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 204, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/nextSibling/6e431b8a091332b1eac06b4a", .name = "nextSibling", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"nextSibling\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 202, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/oldValue/219923fcb9eb926bb7846b38", .name = "oldValue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"oldValue\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 205, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/previousSibling/1aaeb263e8f9ebaa1d4cc2ec", .name = "previousSibling", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"previousSibling\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 201, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/removedNodes/d5667e9f59be1d2d4ef1dc01", .name = "removedNodes", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"removedNodes\",\"static\":false,\"special\":[],\"type\":\"NodeList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NodeList", .kind = .interface, .native_kind = .reference, .idl = "NodeList", .name = "NodeList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 200, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/target/3aac9f37fcfd37eccb352d71", .name = "target", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"target\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 198, .structural_status = .integrated },
        structural.Member{ .id = "MutationRecord/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 197, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/MutationObserver.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
