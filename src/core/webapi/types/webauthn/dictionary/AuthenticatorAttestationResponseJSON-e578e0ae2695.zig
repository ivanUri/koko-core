// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:30
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticatorAttestationResponseJSON",
    .name = "AuthenticatorAttestationResponseJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 30,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticatorAttestationResponseJSON/dictionary-member/attestationObject/2d89545d5e01a1ec4a1f4579", .name = "attestationObject", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attestationObject\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAttestationResponseJSON/dictionary-member/authenticatorData/f95b7e527f9525b463cdfff4", .name = "authenticatorData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"authenticatorData\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAttestationResponseJSON/dictionary-member/clientDataJSON/7be97adf027fd5fd17270c1b", .name = "clientDataJSON", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientDataJSON\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAttestationResponseJSON/dictionary-member/publicKey/44dcc9086223bc7b743cfc29", .name = "publicKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"publicKey\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAttestationResponseJSON/dictionary-member/publicKeyAlgorithm/b92c0434ab51661995c05e59", .name = "publicKeyAlgorithm", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"publicKeyAlgorithm\",\"static\":false,\"special\":[],\"type\":\"COSEAlgorithmIdentifier\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/COSEAlgorithmIdentifier", .kind = .typedef, .native_kind = .typedef, .idl = "COSEAlgorithmIdentifier", .name = "COSEAlgorithmIdentifier", .nullable = false, .target = &.{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAttestationResponseJSON/dictionary-member/transports/549e4161656a0392952f859c", .name = "transports", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transports\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 33, .structural_status = .integrated }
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
