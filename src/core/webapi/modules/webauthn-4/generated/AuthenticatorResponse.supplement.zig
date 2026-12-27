// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "AuthenticatorResponse";
pub const definition_id = "webref/interface/AuthenticatorResponse";
pub const owner = "src/core/webapi/modules/credential-management/credentials_api.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "AuthenticatorResponse/attribute/clientDataJSON/fea55867aaec096c7b1cb4f7", .name = "clientDataJSON", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"clientDataJSON\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webauthn-4.json", .source_line = 0, .structural_status = .typed },
};
