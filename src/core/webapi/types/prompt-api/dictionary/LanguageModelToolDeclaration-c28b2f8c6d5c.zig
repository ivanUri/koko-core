// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:74
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageModelToolDeclaration",
    .name = "LanguageModelToolDeclaration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 74,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LanguageModelToolDeclaration/dictionary-member/description/180fea70779a507e842e6848", .name = "description", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelToolDeclaration/dictionary-member/inputSchema/7b927c62d8dc431d5bb7c931", .name = "inputSchema", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputSchema\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelToolDeclaration/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 75, .structural_status = .integrated }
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
