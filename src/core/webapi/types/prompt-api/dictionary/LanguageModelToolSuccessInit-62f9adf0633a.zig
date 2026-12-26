// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:194
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageModelToolSuccessInit",
    .name = "LanguageModelToolSuccessInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 194,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LanguageModelToolSuccessInit/dictionary-member/callId/62dfe1f78d67fbef77c53ebb", .name = "callId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"callId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 195, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelToolSuccessInit/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 196, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelToolSuccessInit/dictionary-member/result/474d910b8ab251238c50b429", .name = "result", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"result\",\"static\":false,\"special\":[],\"type\":\"sequence<LanguageModelToolResultContent>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LanguageModelToolResultContent", .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelToolResultContent", .name = "LanguageModelToolResultContent", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 197, .structural_status = .integrated }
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
