// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Credential";
pub const definition_id = "webref/interface/Credential";
pub const missing_members = &.{
    structural.Member{ .id = "Credential/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 8, .structural_status = .integrated },
    structural.Member{ .id = "Credential/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 9, .structural_status = .integrated },
    structural.Member{ .id = "Credential/operation/isConditionalMediationAvailable/e75d92e9551486fbdb44dac5", .name = "isConditionalMediationAvailable", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"isConditionalMediationAvailable\",\"static\":true,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<boolean>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<boolean>" }, .source_file = "credential-management.idl", .source_line = 10, .structural_status = .integrated },
};
