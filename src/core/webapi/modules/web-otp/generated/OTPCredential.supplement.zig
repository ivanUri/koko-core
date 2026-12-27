// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "OTPCredential";
pub const definition_id = "webref/interface/OTPCredential";
pub const owner = "src/core/webapi/modules/credential-management/credentials_api.zig";
pub const missing_members = &.{
    structural.Member{ .id = "OTPCredential/attribute/code/df43a45b85367a1117c5b44b", .name = "code", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/web-otp.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
};
