// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: credential-management.idl:70
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PasswordCredentialData",
    .name = "PasswordCredentialData",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "credential-management.idl",
    .source_line = 70,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "CredentialData",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PasswordCredentialData/dictionary-member/iconURL/6099fc8e9f46a657d1e0c5f9", .name = "iconURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"iconURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PasswordCredentialData/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 71, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PasswordCredentialData/dictionary-member/origin/7658fa7f505d45417b8cc878", .name = "origin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PasswordCredentialData/dictionary-member/password/76cc95cda085f6a384280aa3", .name = "password", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"password\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 74, .structural_status = .integrated }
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
