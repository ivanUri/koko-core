// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "FederatedCredential";
pub const definition_id = "webref/interface/FederatedCredential";
pub const missing_members = &.{
    structural.Member{ .id = "FederatedCredential/attribute/iconURL/eac77f5a2e19304efd1dd922", .name = "iconURL", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"iconURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 16, .structural_status = .integrated },
    structural.Member{ .id = "FederatedCredential/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 15, .structural_status = .integrated },
    structural.Member{ .id = "FederatedCredential/attribute/protocol/03a33012296c4403f5ffd756", .name = "protocol", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString?" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 88, .structural_status = .integrated },
    structural.Member{ .id = "FederatedCredential/attribute/provider/f81d7cd9181eaaee8adf2007", .name = "provider", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"provider\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 87, .structural_status = .integrated },
    structural.Member{ .id = "FederatedCredential/constructor/constructor/b054f83728659307c742160f", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"FederatedCredentialInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "credential-management.idl", .source_line = 86, .structural_status = .integrated },
};
