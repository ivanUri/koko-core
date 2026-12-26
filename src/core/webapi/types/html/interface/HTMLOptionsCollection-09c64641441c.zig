// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLOptionsCollection",
    .name = "HTMLOptionsCollection",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 29,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLCollection",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLOptionsCollection/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "HTMLOptionsCollection/attribute/selectedIndex/1048bddce559c86ede63c0dc", .name = "selectedIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectedIndex\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "HTMLOptionsCollection/operation/add/21fd7f21c029cfb075cfc9d0", .name = "add", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"add\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"(HTMLOptionElement or HTMLOptGroupElement)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(HTMLElement or long)?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "element", .type = .{ .id = "union/88513e3783dcbc942e52360f", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/HTMLOptionElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLOptionElement", .name = "HTMLOptionElement", .nullable = false }, .{ .id = "webref/interface/HTMLOptGroupElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLOptGroupElement", .name = "HTMLOptGroupElement", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "before", .type = .{ .id = "union/f889e76116a519216287c765", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/HTMLElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLElement", .name = "HTMLElement", .nullable = false }, .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "HTMLOptionsCollection/operation/remove/70141ad00f1915faf6c278ca", .name = "remove", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"remove\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "HTMLOptionsCollection/operation/undefined/ad3eb150294bf5378b2c5166", .name = "undefined", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"undefined\",\"static\":false,\"special\":[\"setter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"HTMLOptionElement?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "option", .type = .{ .id = "webref/interface/HTMLOptionElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLOptionElement", .name = "HTMLOptionElement", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 32, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/collections/HTMLOptionsCollection.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
