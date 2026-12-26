// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:432
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Attr",
    .name = "Attr",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 432,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Node",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Attr/attribute/localName/e6a81fd08b298c8b5064feb5", .name = "localName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"localName\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 435, .structural_status = .integrated },
        structural.Member{ .id = "Attr/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 436, .structural_status = .integrated },
        structural.Member{ .id = "Attr/attribute/namespaceURI/54cd220e26113f1118905529", .name = "namespaceURI", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"namespaceURI\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 433, .structural_status = .integrated },
        structural.Member{ .id = "Attr/attribute/ownerElement/e4fc341918e5e3f873589452", .name = "ownerElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ownerElement\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 439, .structural_status = .integrated },
        structural.Member{ .id = "Attr/attribute/prefix/40b0db2b233e4c53421cd766", .name = "prefix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"prefix\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 434, .structural_status = .integrated },
        structural.Member{ .id = "Attr/attribute/specified/1c696e8a50c80be57e324257", .name = "specified", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"specified\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 441, .structural_status = .integrated },
        structural.Member{ .id = "Attr/attribute/value/979f5a2a306dc8e8a6b00afa", .name = "value", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 437, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/Attribute.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
