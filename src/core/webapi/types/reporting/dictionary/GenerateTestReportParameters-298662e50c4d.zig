// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: reporting.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GenerateTestReportParameters",
    .name = "GenerateTestReportParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "reporting.idl",
    .source_line = 32,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GenerateTestReportParameters/dictionary-member/group/13dd1bd7125cae6199b81dee", .name = "group", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"group\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "reporting.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GenerateTestReportParameters/dictionary-member/message/319505ab241b27cf281b6f52", .name = "message", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 33, .structural_status = .integrated }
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
