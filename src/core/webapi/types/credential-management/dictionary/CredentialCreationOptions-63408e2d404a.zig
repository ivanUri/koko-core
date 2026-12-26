// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: credential-management.idl:52
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CredentialCreationOptions",
    .name = "CredentialCreationOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "credential-management.idl",
    .source_line = 52,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CredentialCreationOptions/dictionary-member/digital/87f67c4f856cf3ca5db706c0", .name = "digital", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"digital\",\"static\":false,\"special\":[],\"type\":\"DigitalCredentialCreationOptions\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DigitalCredentialCreationOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "DigitalCredentialCreationOptions", .name = "DigitalCredentialCreationOptions", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "digital-credentials.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CredentialCreationOptions/dictionary-member/federated/4fa5ae7fedafa034aa1c6f4c", .name = "federated", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"federated\",\"static\":false,\"special\":[],\"type\":\"FederatedCredentialInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/FederatedCredentialInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "FederatedCredentialInit", .name = "FederatedCredentialInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 110, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CredentialCreationOptions/dictionary-member/mediation/747fd21f6e69ae1a7f21105b", .name = "mediation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mediation\",\"static\":false,\"special\":[],\"type\":\"CredentialMediationRequirement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CredentialMediationRequirement", .kind = .enum, .native_kind = .enum, .idl = "CredentialMediationRequirement", .name = "CredentialMediationRequirement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"optional\"", .source_file = "credential-management.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CredentialCreationOptions/dictionary-member/password/76cc95cda085f6a384280aa3", .name = "password", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"password\",\"static\":false,\"special\":[],\"type\":\"PasswordCredentialInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/PasswordCredentialInit", .kind = .typedef, .native_kind = .typedef, .idl = "PasswordCredentialInit", .name = "PasswordCredentialInit", .nullable = false, .target = &.{ .id = "union/b43b511d4c686aa35b09e72e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 80, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CredentialCreationOptions/dictionary-member/publicKey/44dcc9086223bc7b743cfc29", .name = "publicKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"publicKey\",\"static\":false,\"special\":[],\"type\":\"PublicKeyCredentialCreationOptions\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PublicKeyCredentialCreationOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "PublicKeyCredentialCreationOptions", .name = "PublicKeyCredentialCreationOptions", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CredentialCreationOptions/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 54, .structural_status = .integrated }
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
