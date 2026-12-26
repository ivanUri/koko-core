// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "IdentityProvider";
pub const definition_id = "webref/interface/IdentityProvider";
pub const missing_members = &.{
    structural.Member{ .id = "IdentityProvider/operation/close/8dcb6ddae7b6039e3bf98667", .name = "close", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"close\",\"static\":true,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "fedcm.idl", .source_line = 138, .structural_status = .integrated },
    structural.Member{ .id = "IdentityProvider/operation/getUserInfo/f0b7fbf939ffd0b2f24d6c5b", .name = "getUserInfo", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getUserInfo\",\"static\":true,\"special\":[],\"type\":\"Promise<sequence<IdentityUserInfo>>\",\"returnType\":\"Promise<sequence<IdentityUserInfo>>\",\"arguments\":[{\"type\":\"IdentityProviderConfig\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<sequence<IdentityUserInfo>>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<sequence<IdentityUserInfo>>" }, .source_file = "fedcm.idl", .source_line = 140, .structural_status = .integrated },
    structural.Member{ .id = "IdentityProvider/operation/resolve/940ff91a4ca10144704ff64c", .name = "resolve", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"resolve\",\"static\":true,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"any\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"IdentityResolveOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<undefined>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<undefined>" }, .source_file = "fedcm.idl", .source_line = 139, .structural_status = .integrated },
};
