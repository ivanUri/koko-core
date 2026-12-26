// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:134
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageModelMessage",
    .name = "LanguageModelMessage",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 134,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LanguageModelMessage/dictionary-member/prefix/d2759b679197c6a154f2fcb7", .name = "prefix", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"prefix\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "prompt-api.idl", .source_line = 140, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelMessage/dictionary-member/role/bca21a996d02db711e6ab924", .name = "role", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"role\",\"static\":false,\"special\":[],\"type\":\"LanguageModelMessageRole\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/LanguageModelMessageRole", .kind = .enum, .native_kind = .enum, .idl = "LanguageModelMessageRole", .name = "LanguageModelMessageRole", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 135, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelMessage/operation/required/d509ebf62c2e3eda7a2fac36", .name = "required", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"required\",\"static\":false,\"special\":[],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"DOMString or sequence<LanguageModelMessageContent\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/DOMString or sequence<LanguageModelMessageContent", .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<LanguageModelMessageContent", .name = "DOMString or sequence<LanguageModelMessageContent", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "prompt-api.idl", .source_line = 138, .structural_status = .integrated }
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
