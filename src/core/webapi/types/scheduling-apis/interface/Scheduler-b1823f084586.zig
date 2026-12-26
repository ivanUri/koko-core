// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scheduling-apis.idl:21
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Scheduler",
    .name = "Scheduler",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "scheduling-apis.idl",
    .source_line = 21,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "Scheduler/operation/postTask/f9e141f5ba8c63599901aeb9", .name = "postTask", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"postTask\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":\"Promise<any>\",\"arguments\":[{\"type\":\"SchedulerPostTaskCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SchedulerPostTaskOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .arguments = &.{ .{ .name = "callback", .type = .{ .kind = .callback, .native_kind = .callback, .idl = "SchedulerPostTaskCallback", .name = "SchedulerPostTaskCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "SchedulerPostTaskOptions", .name = "SchedulerPostTaskOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 22, .structural_status = .integrated },
        .{ .id = "Scheduler/operation/yield/9d23f8b6f5a4047e8cf03c21", .name = "yield", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"yield\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 24, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/scheduling-apis/scheduler_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
