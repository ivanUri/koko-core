// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: translation-api.idl:31
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TranslatorCreateCoreOptions",
    .name = "TranslatorCreateCoreOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "translation-api.idl",
    .source_line = 31,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TranslatorCreateCoreOptions/dictionary-member/sourceLanguage/c58198cc5b67265566bee774", .name = "sourceLanguage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sourceLanguage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "translation-api.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TranslatorCreateCoreOptions/dictionary-member/targetLanguage/d87e7efad57494b0750f6469", .name = "targetLanguage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"targetLanguage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "translation-api.idl", .source_line = 33, .structural_status = .integrated }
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
