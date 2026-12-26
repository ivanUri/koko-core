// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cookiestore.idl:36
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CookieInit",
    .name = "CookieInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "cookiestore.idl",
    .source_line = 36,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/domain/fef2036e269cdea6675dce13", .name = "domain", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"domain\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "cookiestore.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/expires/ab37d8b90a8245952c803b45", .name = "expires", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expires\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = true, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "cookiestore.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/maxAge/ccc12ff0dbe9967bf3a57fbf", .name = "maxAge", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxAge\",\"static\":false,\"special\":[],\"type\":\"long long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "cookiestore.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/partitioned/b18a9f60114bffcbabde9433", .name = "partitioned", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"partitioned\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cookiestore.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/path/13638c747f622ebbc7ab8a58", .name = "path", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"path\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"/\"", .source_file = "cookiestore.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/sameSite/6760c8072260376008f826cd", .name = "sameSite", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sameSite\",\"static\":false,\"special\":[],\"type\":\"CookieSameSite\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CookieSameSite", .kind = .enum, .native_kind = .enum, .idl = "CookieSameSite", .name = "CookieSameSite", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"strict\"", .source_file = "cookiestore.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieInit/dictionary-member/value/b3c4014fee55989a2a71ad45", .name = "value", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 38, .structural_status = .integrated }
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
