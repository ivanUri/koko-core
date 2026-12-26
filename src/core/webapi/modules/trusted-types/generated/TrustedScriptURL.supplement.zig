// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/trusted-types/trusted_types.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TrustedScriptURL";
pub const definition_id = "webref/interface/TrustedScriptURL";
pub const missing_members = &.{
    structural.Member{ .id = "TrustedScriptURL/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .unknown, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "trusted-types.idl", .source_line = 20, .structural_status = .integrated },
    structural.Member{ .id = "TrustedScriptURL/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":\"USVString\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "USVString" }, .source_file = "trusted-types.idl", .source_line = 21, .structural_status = .integrated },
};
