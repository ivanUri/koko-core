// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: reporting.idl:9
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/Report",
    .name = "Report",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "reporting.idl",
    .source_line = 9,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/Report/dictionary-member/body/974604d896a5c78c1210db90", .name = "body", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"body\",\"static\":false,\"special\":[],\"type\":\"ReportBody?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/ReportBody", .kind = .dictionary, .native_kind = .dictionary, .idl = "ReportBody", .name = "ReportBody", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Report/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Report/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "reporting.idl", .source_line = 11, .structural_status = .integrated }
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
