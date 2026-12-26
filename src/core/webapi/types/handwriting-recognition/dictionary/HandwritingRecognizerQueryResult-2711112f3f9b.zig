// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HandwritingRecognizerQueryResult",
    .name = "HandwritingRecognizerQueryResult",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 16,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HandwritingRecognizerQueryResult/dictionary-member/hints/8eb497a91eb7ba9607d538f4", .name = "hints", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hints\",\"static\":false,\"special\":[],\"type\":\"HandwritingHintsQueryResult\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/HandwritingHintsQueryResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "HandwritingHintsQueryResult", .name = "HandwritingHintsQueryResult", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingRecognizerQueryResult/dictionary-member/textAlternatives/ba0679b76b21b492ed512666", .name = "textAlternatives", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textAlternatives\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingRecognizerQueryResult/dictionary-member/textSegmentation/8ee83a2e98957e3a5c142f88", .name = "textSegmentation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textSegmentation\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 18, .structural_status = .integrated }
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
