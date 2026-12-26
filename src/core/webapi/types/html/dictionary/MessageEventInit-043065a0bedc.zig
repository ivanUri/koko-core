// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2698
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MessageEventInit",
    .name = "MessageEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2698,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/MessageEventInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2699, .structural_status = .integrated },
        .{ .id = "dictionary/MessageEventInit/dictionary-member/lastEventId/8df5702ebebc735f368711aa", .name = "lastEventId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lastEventId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "html.idl", .source_line = 2701, .structural_status = .integrated },
        .{ .id = "dictionary/MessageEventInit/dictionary-member/origin/7658fa7f505d45417b8cc878", .name = "origin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "html.idl", .source_line = 2700, .structural_status = .integrated },
        .{ .id = "dictionary/MessageEventInit/dictionary-member/ports/b581d5559a41c7edd16b773d", .name = "ports", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ports\",\"static\":false,\"special\":[],\"type\":\"sequence<MessagePort>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "html.idl", .source_line = 2703, .structural_status = .integrated },
        .{ .id = "dictionary/MessageEventInit/dictionary-member/source/67583448df47d2224cd0a48c", .name = "source", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"MessageEventSource?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "MessageEventSource", .name = "MessageEventSource", .nullable = true, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2702, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
