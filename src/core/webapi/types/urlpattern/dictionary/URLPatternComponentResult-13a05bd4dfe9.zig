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
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/URLPatternComponentResult/dictionary-member/input/e0544f7b3ab11855d92e325c", .name = "input", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"input\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 59, .structural_status = .integrated },
        .{ .id = "dictionary/URLPatternComponentResult/unknown/groups/de9017069092b51c54f3fc32", .name = "groups", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"groups\",\"static\":false,\"special\":[],\"type\":\"record<USVString,(USVString or undefined)>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .unknown, .native_kind = .reference, .idl = "", .name = "", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "urlpattern.idl", .source_line = 60, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
