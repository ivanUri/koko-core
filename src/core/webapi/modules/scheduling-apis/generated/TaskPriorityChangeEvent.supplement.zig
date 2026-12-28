// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/TaskPriorityChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TaskPriorityChangeEvent";
pub const definition_id = "webref/interface/TaskPriorityChangeEvent";
pub const owner = "src/core/webapi/modules/event/data/TaskPriorityChangeEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "TaskPriorityChangeEvent/attribute/previousPriority/66cd746ef0c591595322ba87", .name = "previousPriority", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"previousPriority\",\"static\":false,\"special\":[],\"type\":\"TaskPriority\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/TaskPriority", .kind = .@"enum", .native_kind = .@"enum", .idl = "TaskPriority", .name = "TaskPriority", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/scheduling-apis.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "TaskPriorityChangeEvent/constructor/constructor/60e83d27e575be965ecd5caa", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TaskPriorityChangeEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "priorityChangeEventInitDict", .type = .{ .id = "webref/dictionary/TaskPriorityChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TaskPriorityChangeEventInit", .name = "TaskPriorityChangeEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/scheduling-apis.json", .source_line = 0, .structural_status = .typed },
};
