// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: translation-api.idl:82
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageDetectionResult",
    .name = "LanguageDetectionResult",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "translation-api.idl",
    .source_line = 82,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LanguageDetectionResult/dictionary-member/confidence/db11c250feca95c12448952b", .name = "confidence", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"confidence\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "translation-api.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageDetectionResult/dictionary-member/detectedLanguage/cddf697319098edf2e0ad9ea", .name = "detectedLanguage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"detectedLanguage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "translation-api.idl", .source_line = 83, .structural_status = .integrated }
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
