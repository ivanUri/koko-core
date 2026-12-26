// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:50
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IdentityCredentialRequestOptions",
    .name = "IdentityCredentialRequestOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 50,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IdentityCredentialRequestOptions/dictionary-member/context/cdb6edc5fd27ad801587d235", .name = "context", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"context\",\"static\":false,\"special\":[],\"type\":\"IdentityCredentialRequestOptionsContext\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/IdentityCredentialRequestOptionsContext", .kind = .enum, .native_kind = .enum, .idl = "IdentityCredentialRequestOptionsContext", .name = "IdentityCredentialRequestOptionsContext", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"signin\"", .source_file = "fedcm.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityCredentialRequestOptions/dictionary-member/mode/be59e47846a4e4bc74a24cb9", .name = "mode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mode\",\"static\":false,\"special\":[],\"type\":\"IdentityCredentialRequestOptionsMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/IdentityCredentialRequestOptionsMode", .kind = .enum, .native_kind = .enum, .idl = "IdentityCredentialRequestOptionsMode", .name = "IdentityCredentialRequestOptionsMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"passive\"", .source_file = "fedcm.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityCredentialRequestOptions/dictionary-member/providers/d5dd0fc552cd170c586162ad", .name = "providers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"providers\",\"static\":false,\"special\":[],\"type\":\"sequence<IdentityProviderRequestOptions>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/IdentityProviderRequestOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "IdentityProviderRequestOptions", .name = "IdentityProviderRequestOptions", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 51, .structural_status = .integrated }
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
