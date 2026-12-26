// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scheduling-apis.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SchedulerPostTaskOptions",
    .name = "SchedulerPostTaskOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "scheduling-apis.idl",
    .source_line = 12,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SchedulerPostTaskOptions/dictionary-member/delay/566a55fc0ffd3e6dd8266a5c", .name = "delay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"delay\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "scheduling-apis.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SchedulerPostTaskOptions/dictionary-member/priority/ce5356267124fe4c81e50c52", .name = "priority", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"TaskPriority\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/TaskPriority", .kind = .enum, .native_kind = .enum, .idl = "TaskPriority", .name = "TaskPriority", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SchedulerPostTaskOptions/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scheduling-apis.idl", .source_line = 13, .structural_status = .integrated }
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
