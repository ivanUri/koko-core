// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:494
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLEmbedElement",
    .name = "HTMLEmbedElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 494,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLEmbedElement/attribute/align/7233cd47981efa2ef85df5b1", .name = "align", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"align\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3019, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 500, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/hspace/d7db98426d4b3b5fc4d84484", .name = "hspace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"hspace\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3021, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3020, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/src/406391fb7a432292493d8d46", .name = "src", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"src\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 497, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 498, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/vspace/2db292e5070722035c6dba7d", .name = "vspace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"vspace\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3022, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 499, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 495, .structural_status = .integrated },
        structural.Member{ .id = "HTMLEmbedElement/operation/getSVGDocument/78625174f9b29f6216c296c9", .name = "getSVGDocument", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getSVGDocument\",\"static\":false,\"special\":[],\"type\":\"Document?\",\"returnType\":\"Document?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = true }, .return_type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 501, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/html/Embed.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
