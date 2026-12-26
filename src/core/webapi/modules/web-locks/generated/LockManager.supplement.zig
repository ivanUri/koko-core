// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/html/navigator_extras.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "LockManager";
pub const definition_id = "webref/interface/LockManager";
pub const missing_members = &.{
    structural.Member{ .id = "LockManager/operation/query/59e66754d552f7312e0a9a02", .name = "query", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"Promise<LockManagerSnapshot>\",\"returnType\":\"Promise<LockManagerSnapshot>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<LockManagerSnapshot>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<LockManagerSnapshot>" }, .source_file = "web-locks.idl", .source_line = 21, .structural_status = .integrated },
    structural.Member{ .id = "LockManager/operation/request/3fcb347b36af3c0674c8559b", .name = "request", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":\"Promise<any>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"LockOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"LockGrantedCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<any>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<any>" }, .source_file = "web-locks.idl", .source_line = 17, .structural_status = .integrated },
    structural.Member{ .id = "LockManager/operation/request/9297bb7c6573c6afb4573564", .name = "request", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":\"Promise<any>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"LockGrantedCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<any>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<any>" }, .source_file = "web-locks.idl", .source_line = 15, .structural_status = .integrated },
};
