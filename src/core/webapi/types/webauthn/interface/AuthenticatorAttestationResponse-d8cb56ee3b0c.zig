// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:161
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AuthenticatorAttestationResponse",
    .name = "AuthenticatorAttestationResponse",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 161,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "AuthenticatorResponse",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AuthenticatorAttestationResponse/attribute/attestationObject/eb1ece1976dc383c085d7982", .name = "attestationObject", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"attestationObject\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 162, .structural_status = .integrated },
        structural.Member{ .id = "AuthenticatorAttestationResponse/operation/getAuthenticatorData/9be35c38c75ec4a5bd0ace5c", .name = "getAuthenticatorData", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAuthenticatorData\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":\"ArrayBuffer\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 164, .structural_status = .integrated },
        structural.Member{ .id = "AuthenticatorAttestationResponse/operation/getPublicKey/e9b74b92855beb9b6cd823df", .name = "getPublicKey", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPublicKey\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":\"ArrayBuffer?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .return_type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 165, .structural_status = .integrated },
        structural.Member{ .id = "AuthenticatorAttestationResponse/operation/getPublicKeyAlgorithm/311ce6f7e2a5b735510dc3f6", .name = "getPublicKeyAlgorithm", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPublicKeyAlgorithm\",\"static\":false,\"special\":[],\"type\":\"COSEAlgorithmIdentifier\",\"returnType\":\"COSEAlgorithmIdentifier\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/COSEAlgorithmIdentifier", .kind = .typedef, .native_kind = .typedef, .idl = "COSEAlgorithmIdentifier", .name = "COSEAlgorithmIdentifier", .nullable = false, .target = &.{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } }, .return_type = .{ .id = "webref/typedef/COSEAlgorithmIdentifier", .kind = .typedef, .native_kind = .typedef, .idl = "COSEAlgorithmIdentifier", .name = "COSEAlgorithmIdentifier", .nullable = false, .target = &.{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 166, .structural_status = .integrated },
        structural.Member{ .id = "AuthenticatorAttestationResponse/operation/getTransports/3e34ec51e3b3551603de2e32", .name = "getTransports", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTransports\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":\"sequence<DOMString>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 163, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/credential-management/credentials_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
