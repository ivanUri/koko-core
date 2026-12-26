// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "AuthenticatorAssertionResponse";
pub const definition_id = "webref/interface/AuthenticatorAssertionResponse";
pub const missing_members = &.{
    structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/authenticatorData/c1384563c2c95014c1b6ee46", .name = "authenticatorData", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"authenticatorData\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "ArrayBuffer" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webauthn.idl", .source_line = 171, .structural_status = .integrated },
    structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/signature/d3ca4298e364b43c3b805043", .name = "signature", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"signature\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "ArrayBuffer" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webauthn.idl", .source_line = 172, .structural_status = .integrated },
    structural.Member{ .id = "AuthenticatorAssertionResponse/attribute/userHandle/51da5a7e0bce09e923c1a2e4", .name = "userHandle", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"userHandle\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "ArrayBuffer?" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webauthn.idl", .source_line = 173, .structural_status = .integrated },
};
