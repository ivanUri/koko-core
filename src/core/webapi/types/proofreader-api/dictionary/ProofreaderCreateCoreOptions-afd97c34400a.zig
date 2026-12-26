// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: proofreader-api.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ProofreaderCreateCoreOptions",
    .name = "ProofreaderCreateCoreOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "proofreader-api.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ProofreaderCreateCoreOptions/dictionary-member/correctionExplanationLanguage/e1c07cb1a984cf938a27df48", .name = "correctionExplanationLanguage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"correctionExplanationLanguage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreaderCreateCoreOptions/dictionary-member/expectedInputLanguages/8cb765dff6ed8ddf8b1ea3a0", .name = "expectedInputLanguages", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedInputLanguages\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreaderCreateCoreOptions/dictionary-member/includeCorrectionExplanations/bb6b21dd674069b186514b59", .name = "includeCorrectionExplanations", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"includeCorrectionExplanations\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "proofreader-api.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreaderCreateCoreOptions/dictionary-member/includeCorrectionTypes/d8f1c0109f5ff8b772ebe502", .name = "includeCorrectionTypes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"includeCorrectionTypes\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "proofreader-api.idl", .source_line = 24, .structural_status = .integrated }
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
