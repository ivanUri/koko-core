// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:100
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageModelCreateOptions",
    .name = "LanguageModelCreateOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 100,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "LanguageModelCreateCoreOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LanguageModelCreateOptions/dictionary-member/initialPrompts/6f7b3e9ff0993ba31be5e570", .name = "initialPrompts", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initialPrompts\",\"static\":false,\"special\":[],\"type\":\"sequence<LanguageModelMessage>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LanguageModelMessage", .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelMessage", .name = "LanguageModelMessage", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "prompt-api.idl", .source_line = 104, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateOptions/dictionary-member/monitor/eacb8428733283dafed5ce6f", .name = "monitor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"monitor\",\"static\":false,\"special\":[],\"type\":\"CreateMonitorCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/CreateMonitorCallback", .kind = .callback, .native_kind = .callback, .idl = "CreateMonitorCallback", .name = "CreateMonitorCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 102, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LanguageModelCreateOptions/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 101, .structural_status = .integrated }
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
