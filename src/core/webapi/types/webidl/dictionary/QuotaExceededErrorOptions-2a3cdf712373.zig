// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webidl.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/QuotaExceededErrorOptions",
    .name = "QuotaExceededErrorOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webidl.idl",
    .source_line = 14,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/QuotaExceededErrorOptions/dictionary-member/quota/661b26925b1d60b706cf0528", .name = "quota", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"quota\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webidl.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/QuotaExceededErrorOptions/dictionary-member/requested/279f3f3ff1d9f55b8f72aa2f", .name = "requested", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requested\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webidl.idl", .source_line = 16, .structural_status = .integrated }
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
