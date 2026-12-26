// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scheduling-apis.idl:54
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TaskSignal",
    .name = "TaskSignal",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "scheduling-apis.idl",
    .source_line = 54,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "AbortSignal",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TaskSignal/attribute/onprioritychange/8194cb7ac5c524a31c5d5bed", .name = "onprioritychange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onprioritychange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "TaskSignal/attribute/priority/a1b10580600f3866b38e7543", .name = "priority", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"TaskPriority\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/TaskPriority", .kind = .enum, .native_kind = .enum, .idl = "TaskPriority", .name = "TaskPriority", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "TaskSignal/operation/_any/d55a73285f0d8b34afca82cd", .name = "_any", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"_any\",\"static\":true,\"special\":[],\"type\":\"TaskSignal\",\"returnType\":\"TaskSignal\",\"arguments\":[{\"type\":\"sequence<AbortSignal>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TaskSignalAnyInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/TaskSignal", .kind = .interface, .native_kind = .reference, .idl = "TaskSignal", .name = "TaskSignal", .nullable = false }, .return_type = .{ .id = "webref/interface/TaskSignal", .kind = .interface, .native_kind = .reference, .idl = "TaskSignal", .name = "TaskSignal", .nullable = false }, .arguments = &.{ .{ .name = "signals", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "init", .type = .{ .id = "webref/dictionary/TaskSignalAnyInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TaskSignalAnyInit", .name = "TaskSignalAnyInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 55, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/scheduling-apis/task_scheduling.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
