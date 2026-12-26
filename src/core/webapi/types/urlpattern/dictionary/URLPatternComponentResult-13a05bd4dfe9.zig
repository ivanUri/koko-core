// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: urlpattern.idl:58
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/URLPatternComponentResult",
    .name = "URLPatternComponentResult",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "urlpattern.idl",
    .source_line = 58,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/URLPatternComponentResult/dictionary-member/input/e0544f7b3ab11855d92e325c", .name = "input", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"input\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 59, .structural_status = .integrated }, structural.Member{ .id = "dictionary/URLPatternComponentResult/unknown/groups/de9017069092b51c54f3fc32", .name = "groups", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"groups\",\"static\":false,\"special\":[],\"type\":\"record<USVString,(USVString or undefined)>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .{ .id = "union/034ef00426e39cccabfda3e2", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 60, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
