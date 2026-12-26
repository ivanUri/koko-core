// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cookiestore.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CookieStoreDeleteOptions",
    .name = "CookieStoreDeleteOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "cookiestore.idl",
    .source_line = 47,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CookieStoreDeleteOptions/dictionary-member/domain/fef2036e269cdea6675dce13", .name = "domain", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"domain\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "cookiestore.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieStoreDeleteOptions/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieStoreDeleteOptions/dictionary-member/partitioned/b18a9f60114bffcbabde9433", .name = "partitioned", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"partitioned\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cookiestore.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieStoreDeleteOptions/dictionary-member/path/13638c747f622ebbc7ab8a58", .name = "path", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"path\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"/\"", .source_file = "cookiestore.idl", .source_line = 50, .structural_status = .integrated }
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
