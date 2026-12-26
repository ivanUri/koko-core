// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/scheduler_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Scheduling";
pub const definition_id = "webref/interface/Scheduling";
pub const missing_members = &.{
    structural.Member{ .id = "Scheduling/operation/isInputPending/5ecd4d84884400d297a44e13", .name = "isInputPending", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"isInputPending\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"IsInputPendingOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "boolean" }, .source_file = "is-input-pending.idl", .source_line = 11, .structural_status = .integrated },
};
