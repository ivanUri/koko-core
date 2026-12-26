// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:68
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IdentityProviderWellKnown",
    .name = "IdentityProviderWellKnown",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 68,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IdentityProviderWellKnown/dictionary-member/accounts_endpoint/fcbd0b35ae43410fd7ab0905", .name = "accounts_endpoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"accounts_endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 70, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderWellKnown/dictionary-member/login_url/bc59e94afde92a2877e30583", .name = "login_url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"login_url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 71, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderWellKnown/dictionary-member/provider_urls/22b081f059ed1dc99f7eb226", .name = "provider_urls", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"provider_urls\",\"static\":false,\"special\":[],\"type\":\"sequence<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 69, .structural_status = .integrated }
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
