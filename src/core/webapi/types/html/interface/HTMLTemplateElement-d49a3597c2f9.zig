// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1281
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLTemplateElement",
    .name = "HTMLTemplateElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1281,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLTemplateElement/attribute/content/29803ba183b825402992ac1b", .name = "content", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"content\",\"static\":false,\"special\":[],\"type\":\"DocumentFragment\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DocumentFragment", .kind = .interface, .native_kind = .reference, .idl = "DocumentFragment", .name = "DocumentFragment", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1284, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/htmlFor/e05db04266036d484703c640", .name = "htmlFor", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"htmlFor\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1285, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/shadowRootClonable/e93e5326bc159a642ed3cfc0", .name = "shadowRootClonable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shadowRootClonable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1290, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/shadowRootCustomElementRegistry/685e57743af062c026e87cee", .name = "shadowRootCustomElementRegistry", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shadowRootCustomElementRegistry\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1291, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/shadowRootDelegatesFocus/8ad53f6f9d2f474097748e3c", .name = "shadowRootDelegatesFocus", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shadowRootDelegatesFocus\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1287, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/shadowRootMode/6b82a1da2f9ba21423167b75", .name = "shadowRootMode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shadowRootMode\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1286, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/shadowRootSerializable/cf34908eb8c644e0ee267e70", .name = "shadowRootSerializable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shadowRootSerializable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1288, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/attribute/shadowRootSlotAssignment/b6be3a921a4bef29fd50e0a0", .name = "shadowRootSlotAssignment", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"shadowRootSlotAssignment\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1289, .structural_status = .integrated },
        structural.Member{ .id = "HTMLTemplateElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1282, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/html/Template.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
