// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1757
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/ElementContentEditable",
    .name = "ElementContentEditable",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1757,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/ElementContentEditable/attribute/contentEditable/72f7f1dd81cfd6d7554d76cd", .name = "contentEditable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"contentEditable\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1758, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ElementContentEditable/attribute/enterKeyHint/a962a3743aad04e5c6833c88", .name = "enterKeyHint", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"enterKeyHint\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1759, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ElementContentEditable/attribute/inputMode/b052d81c34ff5bf09f58a36a", .name = "inputMode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputMode\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1761, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ElementContentEditable/attribute/isContentEditable/d1e83f4448208ef437ca6cbf", .name = "isContentEditable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isContentEditable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1760, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ElementContentEditable/attribute/virtualKeyboardPolicy/2b7e5c7490472bbb60dce561", .name = "virtualKeyboardPolicy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"virtualKeyboardPolicy\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "virtual-keyboard.idl", .source_line = 20, .structural_status = .integrated }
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
