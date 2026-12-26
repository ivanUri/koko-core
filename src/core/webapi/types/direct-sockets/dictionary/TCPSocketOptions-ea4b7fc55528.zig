// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: direct-sockets.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TCPSocketOptions",
    .name = "TCPSocketOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "direct-sockets.idl",
    .source_line = 27,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TCPSocketOptions/dictionary-member/dnsQueryType/4ac800301a2785b8e8d2c7ef", .name = "dnsQueryType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dnsQueryType\",\"static\":false,\"special\":[],\"type\":\"SocketDnsQueryType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SocketDnsQueryType", .kind = .enum, .native_kind = .enum, .idl = "SocketDnsQueryType", .name = "SocketDnsQueryType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOptions/dictionary-member/keepAliveDelay/debb2f6162f778a35164abb3", .name = "keepAliveDelay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keepAliveDelay\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOptions/dictionary-member/noDelay/cc3318ceee240535a9ed6c54", .name = "noDelay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"noDelay\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "direct-sockets.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOptions/dictionary-member/receiveBufferSize/eddf23e317ba961fbf3682ad", .name = "receiveBufferSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"receiveBufferSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TCPSocketOptions/dictionary-member/sendBufferSize/4817b82c52a352c3ccd89cc6", .name = "sendBufferSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sendBufferSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "direct-sockets.idl", .source_line = 28, .structural_status = .integrated }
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
