// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:56
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticatorAssertionResponseJSON",
    .name = "AuthenticatorAssertionResponseJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 56,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticatorAssertionResponseJSON/dictionary-member/authenticatorData/f95b7e527f9525b463cdfff4", .name = "authenticatorData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"authenticatorData\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAssertionResponseJSON/dictionary-member/clientDataJSON/7be97adf027fd5fd17270c1b", .name = "clientDataJSON", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientDataJSON\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAssertionResponseJSON/dictionary-member/signature/e876ea2696d3559da173ec52", .name = "signature", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signature\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorAssertionResponseJSON/dictionary-member/userHandle/6b8c71d292204d3b95199389", .name = "userHandle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"userHandle\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 60, .structural_status = .integrated }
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
