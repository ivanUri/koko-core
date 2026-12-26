// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: urlpattern.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/URLPatternInit",
    .name = "URLPatternInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "urlpattern.idl",
    .source_line = 29,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/baseURL/9e32fd3d84b83e9bcb20261c", .name = "baseURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"baseURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/hash/554f7b14bf6d39dc04347eca", .name = "hash", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hash\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/hostname/baed4b5f4855a99b8e1a1de4", .name = "hostname", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hostname\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/password/76cc95cda085f6a384280aa3", .name = "password", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"password\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/pathname/09e31697956ae29be9a7b56d", .name = "pathname", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pathname\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/port/5954746c42d801a4708ea02e", .name = "port", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"port\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/protocol/f59dd2ac1f9f67504167a7d3", .name = "protocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/search/bc99caf66dbd86dfd22d9f63", .name = "search", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"search\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/URLPatternInit/dictionary-member/username/f3e41076b79872eb8d05c595", .name = "username", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"username\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 31, .structural_status = .integrated }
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
