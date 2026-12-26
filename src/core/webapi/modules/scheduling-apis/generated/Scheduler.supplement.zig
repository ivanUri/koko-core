// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/scheduler_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Scheduler";
pub const definition_id = "webref/interface/Scheduler";
pub const missing_members = &.{
    structural.Member{ .id = "Scheduler/operation/postTask/f9e141f5ba8c63599901aeb9", .name = "postTask", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"postTask\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":\"Promise<any>\",\"arguments\":[{\"type\":\"SchedulerPostTaskCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SchedulerPostTaskOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<any>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<any>" }, .source_file = "scheduling-apis.idl", .source_line = 22, .structural_status = .integrated },
    structural.Member{ .id = "Scheduler/operation/yield/9d23f8b6f5a4047e8cf03c21", .name = "yield", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"yield\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Promise<undefined>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<undefined>" }, .source_file = "scheduling-apis.idl", .source_line = 24, .structural_status = .integrated },
};
