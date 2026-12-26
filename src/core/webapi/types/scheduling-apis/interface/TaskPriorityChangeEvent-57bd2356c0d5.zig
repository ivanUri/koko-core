// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scheduling-apis.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TaskPriorityChangeEvent",
    .name = "TaskPriorityChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "scheduling-apis.idl",
    .source_line = 28,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "TaskPriorityChangeEvent/attribute/previousPriority/66cd746ef0c591595322ba87", .name = "previousPriority", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"previousPriority\",\"static\":false,\"special\":[],\"type\":\"TaskPriority\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/TaskPriority", .kind = .@"enum", .native_kind = .@"enum", .idl = "TaskPriority", .name = "TaskPriority", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 31, .structural_status = .integrated }, structural.Member{ .id = "TaskPriorityChangeEvent/constructor/constructor/60e83d27e575be965ecd5caa", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TaskPriorityChangeEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "priorityChangeEventInitDict", .type = .{ .id = "webref/dictionary/TaskPriorityChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TaskPriorityChangeEventInit", .name = "TaskPriorityChangeEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 29, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
