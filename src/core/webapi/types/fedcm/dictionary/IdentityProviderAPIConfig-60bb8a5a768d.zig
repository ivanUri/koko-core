// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:86
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IdentityProviderAPIConfig",
    .name = "IdentityProviderAPIConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 86,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/account_label/4f30848e69a1b3dd68343eb3", .name = "account_label", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"account_label\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/accounts_endpoint/fcbd0b35ae43410fd7ab0905", .name = "accounts_endpoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"accounts_endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/branding/cc839056f696b17a7c9898c7", .name = "branding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"branding\",\"static\":false,\"special\":[],\"type\":\"IdentityProviderBranding\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/IdentityProviderBranding", .kind = .dictionary, .native_kind = .dictionary, .idl = "IdentityProviderBranding", .name = "IdentityProviderBranding", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 92, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/client_metadata_endpoint/f7a94ef7d917e94a25036a49", .name = "client_metadata_endpoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"client_metadata_endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/disconnect_endpoint/838ccd7f4b938a29a692ce7a", .name = "disconnect_endpoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"disconnect_endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/id_assertion_endpoint/500fbdb9d6199a4c79f36048", .name = "id_assertion_endpoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id_assertion_endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/login_url/bc59e94afde92a2877e30583", .name = "login_url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"login_url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderAPIConfig/dictionary-member/supports_use_other_account/6136e4e359b2b879e63ebc6d", .name = "supports_use_other_account", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"supports_use_other_account\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "fedcm.idl", .source_line = 93, .structural_status = .integrated }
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
