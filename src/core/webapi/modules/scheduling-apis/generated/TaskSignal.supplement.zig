// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/task_scheduling.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TaskSignal";
pub const definition_id = "webref/interface/TaskSignal";
pub const missing_members = &.{
    structural.Member{ .id = "TaskSignal/attribute/onprioritychange/8194cb7ac5c524a31c5d5bed", .name = "onprioritychange", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"onprioritychange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "EventHandler" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "scheduling-apis.idl", .source_line = 59, .structural_status = .integrated },
    structural.Member{ .id = "TaskSignal/attribute/priority/a1b10580600f3866b38e7543", .name = "priority", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"TaskPriority\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "TaskPriority" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "scheduling-apis.idl", .source_line = 57, .structural_status = .integrated },
    structural.Member{ .id = "TaskSignal/operation/_any/d55a73285f0d8b34afca82cd", .name = "_any", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"_any\",\"static\":true,\"special\":[],\"type\":\"TaskSignal\",\"returnType\":\"TaskSignal\",\"arguments\":[{\"type\":\"sequence<AbortSignal>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TaskSignalAnyInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "TaskSignal" }, .return_type = .{ .kind = .unknown, .idl = "TaskSignal" }, .source_file = "scheduling-apis.idl", .source_line = 55, .structural_status = .integrated },
};
