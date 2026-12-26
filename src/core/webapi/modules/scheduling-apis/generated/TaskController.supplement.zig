// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/task_scheduling.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TaskController";
pub const definition_id = "webref/interface/TaskController";
pub const missing_members = &.{
    structural.Member{ .id = "TaskController/constructor/constructor/604a900c36bcb04b499ad174", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"TaskControllerInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "scheduling-apis.idl", .source_line = 44, .structural_status = .integrated },
    structural.Member{ .id = "TaskController/operation/setPriority/ce80059f0e2b2c96cf1e31a9", .name = "setPriority", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"setPriority\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"TaskPriority\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "scheduling-apis.idl", .source_line = 46, .structural_status = .integrated },
};
