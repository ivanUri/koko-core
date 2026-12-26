// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/base/navigator_extras.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "WakeLock";
pub const definition_id = "webref/interface/WakeLock";
pub const missing_members = &.{
    structural.Member{ .id = "WakeLock/operation/request/de201cc2d15fcc517b2d77ea", .name = "request", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<WakeLockSentinel>\",\"returnType\":\"Promise<WakeLockSentinel>\",\"arguments\":[{\"type\":\"WakeLockType\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"screen\\\"\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<WakeLockSentinel>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<WakeLockSentinel>" }, .source_file = "screen-wake-lock.idl", .source_line = 13, .structural_status = .integrated },
};
