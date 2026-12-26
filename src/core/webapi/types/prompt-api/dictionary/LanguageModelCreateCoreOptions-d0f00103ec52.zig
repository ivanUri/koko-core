// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageModelCreateCoreOptions",
    .name = "LanguageModelCreateCoreOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 81,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LanguageModelCreateCoreOptions/dictionary-member/expectedInputs/337251be9009f26b8e7d02d2", .name = "expectedInputs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedInputs\",\"static\":false,\"special\":[],\"type\":\"sequence<LanguageModelExpected>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LanguageModelExpected", .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelExpected", .name = "LanguageModelExpected", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 92, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateCoreOptions/dictionary-member/expectedOutputs/f778756f189a9193db3c7015", .name = "expectedOutputs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedOutputs\",\"static\":false,\"special\":[],\"type\":\"sequence<LanguageModelExpected>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LanguageModelExpected", .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelExpected", .name = "LanguageModelExpected", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 93, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateCoreOptions/dictionary-member/samplingMode/f283770af105979268b5e914", .name = "samplingMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"samplingMode\",\"static\":false,\"special\":[],\"type\":\"LanguageModelSamplingMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/LanguageModelSamplingMode", .kind = .enum, .native_kind = .enum, .idl = "LanguageModelSamplingMode", .name = "LanguageModelSamplingMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateCoreOptions/dictionary-member/temperature/cbc55eb7c706651aaaf2de75", .name = "temperature", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"temperature\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateCoreOptions/dictionary-member/tools/782ca68a06f253f6ab949834", .name = "tools", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"tools\",\"static\":false,\"special\":[],\"type\":\"sequence<LanguageModelToolDeclaration>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LanguageModelToolDeclaration", .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelToolDeclaration", .name = "LanguageModelToolDeclaration", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "prompt-api.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateCoreOptions/dictionary-member/topK/897248e993ae93a40c2810d3", .name = "topK", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"topK\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 85, .structural_status = .integrated }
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
