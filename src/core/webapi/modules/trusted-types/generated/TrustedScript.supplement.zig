// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/trusted-types/trusted_types.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TrustedScript";
pub const definition_id = "webref/interface/TrustedScript";
pub const missing_members = &.{
    structural.Member{ .id = "TrustedScript/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .unknown, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "trusted-types.idl", .source_line = 14, .structural_status = .integrated },
    structural.Member{ .id = "TrustedScript/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":\"DOMString\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "DOMString" }, .source_file = "trusted-types.idl", .source_line = 15, .structural_status = .integrated },
};
