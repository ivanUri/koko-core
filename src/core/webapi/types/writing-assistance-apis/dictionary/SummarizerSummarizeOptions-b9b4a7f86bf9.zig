// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: writing-assistance-apis.idl:58
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SummarizerSummarizeOptions",
    .name = "SummarizerSummarizeOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "writing-assistance-apis.idl",
    .source_line = 58,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/SummarizerSummarizeOptions/dictionary-member/context/cdb6edc5fd27ad801587d235", .name = "context", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"context\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 60, .structural_status = .integrated },
        .{ .id = "dictionary/SummarizerSummarizeOptions/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "writing-assistance-apis.idl", .source_line = 59, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
