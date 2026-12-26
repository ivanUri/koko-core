// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: sri.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IntegrityViolationReportBody",
    .name = "IntegrityViolationReportBody",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "sri.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ReportBody",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IntegrityViolationReportBody/dictionary-member/blockedURL/e29e5bdaa36b9efe53919846", .name = "blockedURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blockedURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "sri.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntegrityViolationReportBody/dictionary-member/destination/1f1acb84791c66d4572ffbe5", .name = "destination", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"destination\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "sri.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntegrityViolationReportBody/dictionary-member/documentURL/f1a01d062a4f9ccb5f0bd9b6", .name = "documentURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"documentURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "sri.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntegrityViolationReportBody/dictionary-member/reportOnly/256356c468bdfd8c4400bd06", .name = "reportOnly", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reportOnly\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "sri.idl", .source_line = 10, .structural_status = .integrated }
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
