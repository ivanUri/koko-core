// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:249
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLStyleElement",
    .name = "HTMLStyleElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 249,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLStyleElement/attribute/blocking/1c7e505795b8a130930bb17e", .name = "blocking", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blocking\",\"static\":false,\"special\":[],\"type\":\"DOMTokenList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMTokenList", .kind = .interface, .native_kind = .reference, .idl = "DOMTokenList", .name = "DOMTokenList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 254, .structural_status = .integrated },
        structural.Member{ .id = "HTMLStyleElement/attribute/disabled/6c1f61c918a04a56c52d9976", .name = "disabled", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"disabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 252, .structural_status = .integrated },
        structural.Member{ .id = "HTMLStyleElement/attribute/media/5072922c0c7ecaa80cba59df", .name = "media", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"media\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 253, .structural_status = .integrated },
        structural.Member{ .id = "HTMLStyleElement/attribute/sheet/ba23e8aef8fb0b50c6c4a0d8", .name = "sheet", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sheet\",\"static\":false,\"special\":[],\"type\":\"CSSStyleSheet?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "HTMLStyleElement/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3138, .structural_status = .integrated },
        structural.Member{ .id = "HTMLStyleElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 250, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/html/Style.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
