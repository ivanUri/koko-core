// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:120
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IdentityProviderClientMetadata",
    .name = "IdentityProviderClientMetadata",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 120,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IdentityProviderClientMetadata/dictionary-member/client_is_third_party_to_top_frame_origin/2c99b45bbd13d0cd38fe12d0", .name = "client_is_third_party_to_top_frame_origin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"client_is_third_party_to_top_frame_origin\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "fedcm.idl", .source_line = 123, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderClientMetadata/dictionary-member/privacy_policy_url/b0f57e047cbf7b5466a11321", .name = "privacy_policy_url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"privacy_policy_url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 121, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderClientMetadata/dictionary-member/terms_of_service_url/f79ae8e7f47a1707f8c8d3b1", .name = "terms_of_service_url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"terms_of_service_url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 122, .structural_status = .integrated }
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
