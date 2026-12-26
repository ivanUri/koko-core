// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: writing-assistance-apis.idl:156
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RewriterCreateCoreOptions",
    .name = "RewriterCreateCoreOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "writing-assistance-apis.idl",
    .source_line = 156,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RewriterCreateCoreOptions/dictionary-member/expectedContextLanguages/9d22880ec47afbeeaec8933c", .name = "expectedContextLanguages", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedContextLanguages\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 162, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RewriterCreateCoreOptions/dictionary-member/expectedInputLanguages/8cb765dff6ed8ddf8b1ea3a0", .name = "expectedInputLanguages", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expectedInputLanguages\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 161, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RewriterCreateCoreOptions/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"RewriterFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RewriterFormat", .kind = .enum, .native_kind = .enum, .idl = "RewriterFormat", .name = "RewriterFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"as-is\"", .source_file = "writing-assistance-apis.idl", .source_line = 158, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RewriterCreateCoreOptions/dictionary-member/length/4a776683b7c5d03734db0c1d", .name = "length", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"RewriterLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RewriterLength", .kind = .enum, .native_kind = .enum, .idl = "RewriterLength", .name = "RewriterLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"as-is\"", .source_file = "writing-assistance-apis.idl", .source_line = 159, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RewriterCreateCoreOptions/dictionary-member/outputLanguage/a0cc8da7d75393c391f41ee4", .name = "outputLanguage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputLanguage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 163, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RewriterCreateCoreOptions/dictionary-member/tone/e3f728050e766324d56e8ab4", .name = "tone", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"tone\",\"static\":false,\"special\":[],\"type\":\"RewriterTone\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RewriterTone", .kind = .enum, .native_kind = .enum, .idl = "RewriterTone", .name = "RewriterTone", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"as-is\"", .source_file = "writing-assistance-apis.idl", .source_line = 157, .structural_status = .integrated }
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
