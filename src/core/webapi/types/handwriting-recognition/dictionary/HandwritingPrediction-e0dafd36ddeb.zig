// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:84
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HandwritingPrediction",
    .name = "HandwritingPrediction",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 84,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HandwritingPrediction/dictionary-member/segmentationResult/92941013205772eea426f233", .name = "segmentationResult", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"segmentationResult\",\"static\":false,\"special\":[],\"type\":\"sequence<HandwritingSegment>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HandwritingSegment", .kind = .dictionary, .native_kind = .dictionary, .idl = "HandwritingSegment", .name = "HandwritingSegment", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 86, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingPrediction/dictionary-member/text/0437431fc873ddb19831502d", .name = "text", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"text\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 85, .structural_status = .integrated }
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
