// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DigitalCredential";
pub const definition_id = "webref/interface/DigitalCredential";
pub const missing_members = &.{
    structural.Member{ .id = "DigitalCredential/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "object" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "digital-credentials.idl", .source_line = 38, .structural_status = .integrated },
    structural.Member{ .id = "DigitalCredential/attribute/protocol/03a33012296c4403f5ffd756", .name = "protocol", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"DigitalCredentialProtocol\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DigitalCredentialProtocol" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "digital-credentials.idl", .source_line = 37, .structural_status = .integrated },
    structural.Member{ .id = "DigitalCredential/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "object" }, .return_type = .{ .kind = .unknown, .idl = "object" }, .source_file = "digital-credentials.idl", .source_line = 36, .structural_status = .integrated },
    structural.Member{ .id = "DigitalCredential/operation/userAgentAllowsProtocol/6b6de969803185a4dffe061f", .name = "userAgentAllowsProtocol", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"userAgentAllowsProtocol\",\"static\":true,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "boolean" }, .source_file = "digital-credentials.idl", .source_line = 39, .structural_status = .integrated },
};
