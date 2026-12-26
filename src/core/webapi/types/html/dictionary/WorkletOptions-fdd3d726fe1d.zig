// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2875
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WorkletOptions",
    .name = "WorkletOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2875,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/WorkletOptions/dictionary-member/credentials/87dd5c2c1891b5c6e5047d06", .name = "credentials", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"credentials\",\"static\":false,\"special\":[],\"type\":\"RequestCredentials\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RequestCredentials", .kind = .@"enum", .native_kind = .@"enum", .idl = "RequestCredentials", .name = "RequestCredentials", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"same-origin\"", .source_file = "html.idl", .source_line = 2876, .structural_status = .integrated }},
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
