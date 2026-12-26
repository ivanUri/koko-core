// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scheduling-apis.idl:49
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TaskSignalAnyInit",
    .name = "TaskSignalAnyInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "scheduling-apis.idl",
    .source_line = 49,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TaskSignalAnyInit/operation/anonymous/2da39600f6cfbf0a817ac80a", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(TaskPriority or TaskSignal)priority=\",\"returnType\":\"(TaskPriority or TaskSignal)priority=\",\"arguments\":[{\"type\":\"TaskPriority or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(TaskPriority or TaskSignal)priority=", .kind = .external, .native_kind = .reference, .idl = "(TaskPriority or TaskSignal)priority=", .name = "(TaskPriority or TaskSignal)priority=", .nullable = false }, .return_type = .{ .id = "external/(TaskPriority or TaskSignal)priority=", .kind = .external, .native_kind = .reference, .idl = "(TaskPriority or TaskSignal)priority=", .name = "(TaskPriority or TaskSignal)priority=", .nullable = false }, .arguments = &.{ .{ .name = "TaskSignal", .type = .{ .id = "external/TaskPriority or", .kind = .external, .native_kind = .reference, .idl = "TaskPriority or", .name = "TaskPriority or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 50, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
