// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:825
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLTableSectionElement",
    .name = "HTMLTableSectionElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 825,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLTableSectionElement/attribute/align/7233cd47981efa2ef85df5b1", .name = "align", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"align\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3161, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/attribute/ch/e4bdf40f3ecda049204c1c12", .name = "ch", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ch\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3162, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/attribute/chOff/61d0ea7d64c13313a49ac73a", .name = "chOff", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"chOff\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3163, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/attribute/rows/ca7b3868afc4def4182c3388", .name = "rows", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rows\",\"static\":false,\"special\":[],\"type\":\"HTMLCollection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLCollection", .kind = .interface, .native_kind = .reference, .idl = "HTMLCollection", .name = "HTMLCollection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 828, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/attribute/vAlign/50df989fa74c3931ea9981de", .name = "vAlign", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"vAlign\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3164, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 826, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/operation/deleteRow/0586146c9cb27c151c44b269", .name = "deleteRow", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"deleteRow\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 830, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTableSectionElement/operation/insertRow/da8420caac8254dfdf31f5f6", .name = "insertRow", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"insertRow\",\"static\":false,\"special\":[],\"type\":\"HTMLTableRowElement\",\"returnType\":\"HTMLTableRowElement\",\"arguments\":[{\"type\":\"long\",\"optional\":true,\"variadic\":false,\"default\":\"-1\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLTableRowElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLTableRowElement", .name = "HTMLTableRowElement", .nullable = false }, .return_type = .{ .id = "webref/interface/HTMLTableRowElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLTableRowElement", .name = "HTMLTableRowElement", .nullable = false }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .optional = true, .variadic = false, .default_value = "-1", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 829, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/html/TableSection.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
