// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/permissions/Permissions.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Permissions";
pub const definition_id = "webref/interface/Permissions";
pub const missing_members = &.{
    structural.Member{ .id = "Permissions/operation/query/8bc33b16d9e6947f3d2af3c1", .name = "query", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionStatus>\",\"returnType\":\"Promise<PermissionStatus>\",\"arguments\":[{\"type\":\"object\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<PermissionStatus>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<PermissionStatus>" }, .source_file = "permissions.idl", .source_line = 18, .structural_status = .integrated },
    structural.Member{ .id = "Permissions/operation/request/7455cada6b141b56eb39232f", .name = "request", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionStatus>\",\"returnType\":\"Promise<PermissionStatus>\",\"arguments\":[{\"type\":\"object\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<PermissionStatus>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<PermissionStatus>" }, .source_file = "permissions-request.idl", .source_line = 7, .structural_status = .integrated },
    structural.Member{ .id = "Permissions/operation/revoke/2bfd3effa086b961d37ff3dc", .name = "revoke", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"revoke\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionStatus>\",\"returnType\":\"Promise<PermissionStatus>\",\"arguments\":[{\"type\":\"object\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<PermissionStatus>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<PermissionStatus>" }, .source_file = "permissions-revoke.idl", .source_line = 7, .structural_status = .integrated },
};
