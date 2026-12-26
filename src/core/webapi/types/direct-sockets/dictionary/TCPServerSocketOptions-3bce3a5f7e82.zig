// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: direct-sockets.idl:135
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TCPServerSocketOptions",
    .name = "TCPServerSocketOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "direct-sockets.idl",
    .source_line = 135,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/TCPServerSocketOptions/dictionary-member/backlog/a5d1a19650a3a81b1c478225", .name = "backlog", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"backlog\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 137, .structural_status = .integrated },
        .{ .id = "dictionary/TCPServerSocketOptions/dictionary-member/ipv6Only/96b52231f73fc1735a369398", .name = "ipv6Only", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ipv6Only\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 139, .structural_status = .integrated },
        .{ .id = "dictionary/TCPServerSocketOptions/dictionary-member/localPort/df622ab5bb697609f6a280c3", .name = "localPort", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"localPort\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 136, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
