// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:170
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AuthenticatorAssertionResponse",
    .name = "AuthenticatorAssertionResponse",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 170,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "AuthenticatorResponse",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/authenticatorData/c1384563c2c95014c1b6ee46", .name = "authenticatorData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"authenticatorData\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 171, .structural_status = .integrated },
        structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/signature/d3ca4298e364b43c3b805043", .name = "signature", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"signature\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 172, .structural_status = .integrated },
        structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/userHandle/51da5a7e0bce09e923c1a2e4", .name = "userHandle", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"userHandle\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 173, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/credential-management/credentials_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
