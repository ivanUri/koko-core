// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:48
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SpeechRecognitionOptions",
    .name = "SpeechRecognitionOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 48,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SpeechRecognitionOptions/dictionary-member/langs/84fba543958005e821de1e27", .name = "langs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"langs\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechRecognitionOptions/dictionary-member/processLocally/3b996ecc8b514ad52bbeb90a", .name = "processLocally", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"processLocally\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "speech-api.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechRecognitionOptions/dictionary-member/quality/a407bd2e0d99315958ed834e", .name = "quality", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"quality\",\"static\":false,\"special\":[],\"type\":\"SpeechRecognitionQuality\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SpeechRecognitionQuality", .kind = .enum, .native_kind = .enum, .idl = "SpeechRecognitionQuality", .name = "SpeechRecognitionQuality", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"command\"", .source_file = "speech-api.idl", .source_line = 51, .structural_status = .integrated }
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
