// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/permissions/Permissions.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PermissionStatus";
pub const definition_id = "webref/interface/PermissionStatus";
pub const missing_members = &.{
    structural.Member{ .id = "PermissionStatus/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "permissions.idl", .source_line = 28, .structural_status = .integrated },
    structural.Member{ .id = "PermissionStatus/attribute/onchange/6691fb272de23bff31c272f5", .name = "onchange", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"onchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "EventHandler" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "permissions.idl", .source_line = 29, .structural_status = .integrated },
    structural.Member{ .id = "PermissionStatus/attribute/state/374014d2031e0a2d77d22fa1", .name = "state", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"PermissionState\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "PermissionState" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "permissions.idl", .source_line = 27, .structural_status = .integrated },
};
