// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2820
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WorkerOptions",
    .name = "WorkerOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2820,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/WorkerOptions/dictionary-member/credentials/87dd5c2c1891b5c6e5047d06", .name = "credentials", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"credentials\",\"static\":false,\"special\":[],\"type\":\"RequestCredentials\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "RequestCredentials", .name = "RequestCredentials", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"same-origin\"", .source_file = "html.idl", .source_line = 2823, .structural_status = .integrated },
        .{ .id = "dictionary/WorkerOptions/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "html.idl", .source_line = 2821, .structural_status = .integrated },
        .{ .id = "dictionary/WorkerOptions/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"WorkerType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "WorkerType", .name = "WorkerType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"classic\"", .source_file = "html.idl", .source_line = 2822, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
