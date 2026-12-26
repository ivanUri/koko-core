// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/trusted-types/trusted_types.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TrustedScriptURL";
pub const definition_id = "webref/interface/TrustedScriptURL";
pub const owner = "src/core/webapi/modules/trusted-types/trusted_types.zig";
pub const missing_members = &.{
    structural.Member{ .id = "TrustedScriptURL/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 20, .structural_status = .typed },
    structural.Member{ .id = "TrustedScriptURL/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":\"USVString\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 21, .structural_status = .typed },
};

pub const unverified_members = &.{
};
