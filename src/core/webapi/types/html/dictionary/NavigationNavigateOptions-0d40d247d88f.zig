// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1981
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NavigationNavigateOptions",
    .name = "NavigationNavigateOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1981,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "NavigationOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/NavigationNavigateOptions/dictionary-member/history/2a5d46256f78529d3f742d7d", .name = "history", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"history\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryBehavior\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationHistoryBehavior", .kind = .@"enum", .native_kind = .@"enum", .idl = "NavigationHistoryBehavior", .name = "NavigationHistoryBehavior", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"auto\"", .source_file = "html.idl", .source_line = 1983, .structural_status = .integrated }, structural.Member{ .id = "dictionary/NavigationNavigateOptions/dictionary-member/state/595547a2b332b69c3d86264e", .name = "state", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1982, .structural_status = .integrated } },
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
