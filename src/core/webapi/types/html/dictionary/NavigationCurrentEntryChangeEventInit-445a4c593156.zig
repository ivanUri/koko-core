// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2117
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NavigationCurrentEntryChangeEventInit",
    .name = "NavigationCurrentEntryChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2117,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/NavigationCurrentEntryChangeEventInit/dictionary-member/from/bcc1c88ca919fb7585088482", .name = "from", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"from\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2119, .structural_status = .integrated }, structural.Member{ .id = "dictionary/NavigationCurrentEntryChangeEventInit/dictionary-member/navigationType/dcbea60f7767adf560a77904", .name = "navigationType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"navigationType\",\"static\":false,\"special\":[],\"type\":\"NavigationType?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationType", .kind = .@"enum", .native_kind = .@"enum", .idl = "NavigationType", .name = "NavigationType", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2118, .structural_status = .integrated } },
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
