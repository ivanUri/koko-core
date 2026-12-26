// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: crash-reporting.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CrashReportBody",
    .name = "CrashReportBody",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "crash-reporting.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ReportBody",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CrashReportBody/dictionary-member/crash_report_api/7f8329511ef626cb6a59d20e", .name = "crash_report_api", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"crash_report_api\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "crash-reporting.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CrashReportBody/dictionary-member/is_top_level/6a96c449aa1017048520674c", .name = "is_top_level", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"is_top_level\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "crash-reporting.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CrashReportBody/dictionary-member/reason/f40036c85920c179737f1922", .name = "reason", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "crash-reporting.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CrashReportBody/dictionary-member/stack/a37f749eb37b26291899a778", .name = "stack", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stack\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "crash-reporting.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CrashReportBody/dictionary-member/visibility_state/431c2ff20eeffb2613bf3cdc", .name = "visibility_state", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"visibility_state\",\"static\":false,\"special\":[],\"type\":\"DocumentVisibilityState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/DocumentVisibilityState", .kind = .enum, .native_kind = .enum, .idl = "DocumentVisibilityState", .name = "DocumentVisibilityState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "crash-reporting.idl", .source_line = 10, .structural_status = .integrated }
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
