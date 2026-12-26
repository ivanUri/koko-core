// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:116
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SpeechRecognitionEventInit",
    .name = "SpeechRecognitionEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 116,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SpeechRecognitionEventInit/dictionary-member/resultIndex/895cf87e8450d14bc9c9179a", .name = "resultIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resultIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "speech-api.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechRecognitionEventInit/dictionary-member/results/37810821b8925d0057dc5ba4", .name = "results", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"results\",\"static\":false,\"special\":[],\"type\":\"SpeechRecognitionResultList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/SpeechRecognitionResultList", .kind = .interface, .native_kind = .reference, .idl = "SpeechRecognitionResultList", .name = "SpeechRecognitionResultList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 118, .structural_status = .integrated }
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
