// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:197
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SpeechSynthesisEventInit",
    .name = "SpeechSynthesisEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 197,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SpeechSynthesisEventInit/dictionary-member/charIndex/3b891d41ce871e026952bbf3", .name = "charIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"charIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "speech-api.idl", .source_line = 199, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechSynthesisEventInit/dictionary-member/charLength/8b383d044e9934f76d96a6db", .name = "charLength", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"charLength\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "speech-api.idl", .source_line = 200, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechSynthesisEventInit/dictionary-member/elapsedTime/306083661400d24f6083c71b", .name = "elapsedTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"elapsedTime\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "speech-api.idl", .source_line = 201, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechSynthesisEventInit/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "speech-api.idl", .source_line = 202, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SpeechSynthesisEventInit/dictionary-member/utterance/134c9c78fa6b40eb40d48e1b", .name = "utterance", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"utterance\",\"static\":false,\"special\":[],\"type\":\"SpeechSynthesisUtterance\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/SpeechSynthesisUtterance", .kind = .interface, .native_kind = .reference, .idl = "SpeechSynthesisUtterance", .name = "SpeechSynthesisUtterance", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 198, .structural_status = .integrated }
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
