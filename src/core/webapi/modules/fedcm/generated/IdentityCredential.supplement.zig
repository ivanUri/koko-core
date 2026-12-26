// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "IdentityCredential";
pub const definition_id = "webref/interface/IdentityCredential";
pub const missing_members = &.{
    structural.Member{ .id = "IdentityCredential/attribute/configURL/625c41a1f6d57f9c582fe683", .name = "configURL", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"configURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "fedcm.idl", .source_line = 15, .structural_status = .integrated },
    structural.Member{ .id = "IdentityCredential/attribute/isAutoSelected/afabd5b29f931a566be6746b", .name = "isAutoSelected", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"isAutoSelected\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "fedcm.idl", .source_line = 14, .structural_status = .integrated },
    structural.Member{ .id = "IdentityCredential/attribute/token/0ab3dadc19f0490597424c1c", .name = "token", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"token\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "any" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "fedcm.idl", .source_line = 13, .structural_status = .integrated },
    structural.Member{ .id = "IdentityCredential/operation/disconnect/b46dc085c6373013970434ba", .name = "disconnect", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"disconnect\",\"static\":true,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"IdentityCredentialDisconnectOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<undefined>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<undefined>" }, .source_file = "fedcm.idl", .source_line = 12, .structural_status = .integrated },
};
