// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: writing-assistance-apis.idl:51
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SummarizerCreateOptions",
    .name = "SummarizerCreateOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "writing-assistance-apis.idl",
    .source_line = 51,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "SummarizerCreateCoreOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SummarizerCreateOptions/dictionary-member/monitor/eacb8428733283dafed5ce6f", .name = "monitor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"monitor\",\"static\":false,\"special\":[],\"type\":\"CreateMonitorCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/CreateMonitorCallback", .kind = .callback, .native_kind = .callback, .idl = "CreateMonitorCallback", .name = "CreateMonitorCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateOptions/dictionary-member/sharedContext/c617a541ea6ab50c6f37ef90", .name = "sharedContext", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sharedContext\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SummarizerCreateOptions/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 52, .structural_status = .integrated }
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
