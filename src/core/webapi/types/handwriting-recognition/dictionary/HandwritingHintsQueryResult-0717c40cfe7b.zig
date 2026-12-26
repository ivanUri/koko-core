// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HandwritingHintsQueryResult",
    .name = "HandwritingHintsQueryResult",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 22,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HandwritingHintsQueryResult/dictionary-member/alternatives/cab590c816d9593985d2c15b", .name = "alternatives", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alternatives\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingHintsQueryResult/dictionary-member/inputType/7a0bbb5948e39d0dfa44735b", .name = "inputType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputType\",\"static\":false,\"special\":[],\"type\":\"sequence<HandwritingInputType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/HandwritingInputType", .kind = .enum, .native_kind = .enum, .idl = "HandwritingInputType", .name = "HandwritingInputType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingHintsQueryResult/dictionary-member/recognitionType/15e4008c5050408b5addd00f", .name = "recognitionType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"recognitionType\",\"static\":false,\"special\":[],\"type\":\"sequence<HandwritingRecognitionType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/HandwritingRecognitionType", .kind = .enum, .native_kind = .enum, .idl = "HandwritingRecognitionType", .name = "HandwritingRecognitionType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingHintsQueryResult/dictionary-member/textContext/0778375d78c77134b82769bc", .name = "textContext", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textContext\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 25, .structural_status = .integrated }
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
