// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "AuthenticatorAssertionResponse";
pub const definition_id = "webref/interface/AuthenticatorAssertionResponse";
pub const owner = "src/core/webapi/modules/credential-management/credentials_api.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/authenticatorData/c1384563c2c95014c1b6ee46", .name = "authenticatorData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"authenticatorData\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webauthn-4.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/signature/d3ca4298e364b43c3b805043", .name = "signature", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"signature\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webauthn-4.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/userHandle/51da5a7e0bce09e923c1a2e4", .name = "userHandle", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"userHandle\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webauthn-4.json", .source_line = 0, .structural_status = .typed },
};
