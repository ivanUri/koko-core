// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: content-index.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ContentDescription",
    .name = "ContentDescription",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "content-index.idl",
    .source_line = 22,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ContentDescription/dictionary-member/category/60d8e7be52ff2e383846a440", .name = "category", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"category\",\"static\":false,\"special\":[],\"type\":\"ContentCategory\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ContentCategory", .kind = .enum, .native_kind = .enum, .idl = "ContentCategory", .name = "ContentCategory", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "content-index.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContentDescription/dictionary-member/description/180fea70779a507e842e6848", .name = "description", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "content-index.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContentDescription/dictionary-member/icons/80fee3771bad0a0c38cba45b", .name = "icons", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"icons\",\"static\":false,\"special\":[],\"type\":\"sequence<ImageResource>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ImageResource", .kind = .dictionary, .native_kind = .dictionary, .idl = "ImageResource", .name = "ImageResource", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "content-index.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContentDescription/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "content-index.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContentDescription/dictionary-member/title/510bceda07b4fed00d59dae3", .name = "title", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "content-index.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ContentDescription/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "content-index.idl", .source_line = 28, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
