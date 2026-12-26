// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fetch.idl:110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ResponseInit",
    .name = "ResponseInit",
    .kind = .dictionary,
    .specification = "FETCH",
    .source_file = "fetch.idl",
    .source_line = 110,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/ResponseInit/dictionary-member/headers/d83a35fc24f861f8188a32f5", .name = "headers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"headers\",\"static\":false,\"special\":[],\"type\":\"HeadersInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "HeadersInit", .name = "HeadersInit", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fetch.idl", .source_line = 113, .structural_status = .integrated },
        .{ .id = "dictionary/ResponseInit/dictionary-member/status/7c194bbfb455cb29d377f178", .name = "status", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"status\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "200", .source_file = "fetch.idl", .source_line = 111, .structural_status = .integrated },
        .{ .id = "dictionary/ResponseInit/dictionary-member/statusText/75c2404a091a8192c89a8510", .name = "statusText", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"statusText\",\"static\":false,\"special\":[],\"type\":\"ByteString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "ByteString", .name = "ByteString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "fetch.idl", .source_line = 112, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
