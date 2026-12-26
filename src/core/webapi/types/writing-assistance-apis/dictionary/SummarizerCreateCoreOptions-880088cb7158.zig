// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: writing-assistance-apis.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SummarizerCreateCoreOptions",
    .name = "SummarizerCreateCoreOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "writing-assistance-apis.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/expectedContextLanguages/9d22880ec47afbeeaec8933c", .name = "expectedContextLanguages", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedContextLanguages\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/expectedInputLanguages/8cb765dff6ed8ddf8b1ea3a0", .name = "expectedInputLanguages", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedInputLanguages\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"SummarizerFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SummarizerFormat", .kind = .enum, .native_kind = .enum, .idl = "SummarizerFormat", .name = "SummarizerFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"markdown\"", .source_file = "writing-assistance-apis.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/length/4a776683b7c5d03734db0c1d", .name = "length", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"SummarizerLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SummarizerLength", .kind = .enum, .native_kind = .enum, .idl = "SummarizerLength", .name = "SummarizerLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"short\"", .source_file = "writing-assistance-apis.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/outputLanguage/a0cc8da7d75393c391f41ee4", .name = "outputLanguage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputLanguage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/preference/3c9286b5e286edcd46247a60", .name = "preference", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"preference\",\"static\":false,\"special\":[],\"type\":\"PerformancePreference\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PerformancePreference", .kind = .enum, .native_kind = .enum, .idl = "PerformancePreference", .name = "PerformancePreference", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"auto\"", .source_file = "writing-assistance-apis.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateCoreOptions/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"SummarizerType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SummarizerType", .kind = .enum, .native_kind = .enum, .idl = "SummarizerType", .name = "SummarizerType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"key-points\"", .source_file = "writing-assistance-apis.idl", .source_line = 40, .structural_status = .integrated }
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
