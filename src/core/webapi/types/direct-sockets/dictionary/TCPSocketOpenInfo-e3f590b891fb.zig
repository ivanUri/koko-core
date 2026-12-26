// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: direct-sockets.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TCPSocketOpenInfo",
    .name = "TCPSocketOpenInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "direct-sockets.idl",
    .source_line = 37,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TCPSocketOpenInfo/dictionary-member/localAddress/d8112c4ceab9efe673d52b5e", .name = "localAddress", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"localAddress\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOpenInfo/dictionary-member/localPort/df622ab5bb697609f6a280c3", .name = "localPort", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"localPort\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOpenInfo/dictionary-member/readable/ab3f83a264cec084028540d4", .name = "readable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ReadableStream", .kind = .interface, .native_kind = .reference, .idl = "ReadableStream", .name = "ReadableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOpenInfo/dictionary-member/remoteAddress/3f74aedf6163f037546455e2", .name = "remoteAddress", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"remoteAddress\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOpenInfo/dictionary-member/remotePort/6504e935d645dc17e8694b64", .name = "remotePort", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"remotePort\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOpenInfo/dictionary-member/writable/ed9effbb7040c97f683e7bca", .name = "writable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"writable\",\"static\":false,\"special\":[],\"type\":\"WritableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WritableStream", .kind = .interface, .native_kind = .reference, .idl = "WritableStream", .name = "WritableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 39, .structural_status = .integrated }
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
