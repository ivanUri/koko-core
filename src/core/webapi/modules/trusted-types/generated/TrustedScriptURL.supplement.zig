// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/trusted-types/trusted_types.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TrustedScriptURL";
pub const definition_id = "webref/interface/TrustedScriptURL";
pub const owner = "src/core/webapi/modules/trusted-types/trusted_types.zig";
pub const missing_members = &.{
    structural.Member{ .id = "TrustedScriptURL/operation/stringifier/526b5596c3fc6f7f842fe2e9", .name = "stringifier", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/trusted-types.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "TrustedScriptURL/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":\"USVString\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/trusted-types.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
};
