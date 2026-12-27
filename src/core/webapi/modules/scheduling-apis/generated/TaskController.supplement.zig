// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/task_scheduling.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TaskController";
pub const definition_id = "webref/interface/TaskController";
pub const owner = "src/core/webapi/modules/scheduling-apis/task_scheduling.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "TaskController/constructor/constructor/604a900c36bcb04b499ad174", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"TaskControllerInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/TaskControllerInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TaskControllerInit", .name = "TaskControllerInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/scheduling-apis.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "TaskController/operation/setPriority/ce80059f0e2b2c96cf1e31a9", .name = "setPriority", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setPriority\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"TaskPriority\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "priority", .type = .{ .id = "webref/enum/TaskPriority", .kind = .@"enum", .native_kind = .@"enum", .idl = "TaskPriority", .name = "TaskPriority", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/scheduling-apis.json", .source_line = 0, .structural_status = .typed },
};
