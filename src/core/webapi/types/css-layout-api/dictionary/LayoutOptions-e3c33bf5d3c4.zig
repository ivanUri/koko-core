// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LayoutOptions",
    .name = "LayoutOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 16,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/LayoutOptions/dictionary-member/childDisplay/8b5c88ce30bd30143ed91930", .name = "childDisplay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"childDisplay\",\"static\":false,\"special\":[],\"type\":\"ChildDisplayType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ChildDisplayType", .kind = .@"enum", .native_kind = .@"enum", .idl = "ChildDisplayType", .name = "ChildDisplayType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"block\"", .source_file = "css-layout-api.idl", .source_line = 17, .structural_status = .integrated }, structural.Member{ .id = "dictionary/LayoutOptions/dictionary-member/sizing/1a121b8bf6546dec18aab8f9", .name = "sizing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sizing\",\"static\":false,\"special\":[],\"type\":\"LayoutSizingMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/LayoutSizingMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "LayoutSizingMode", .name = "LayoutSizingMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"block-like\"", .source_file = "css-layout-api.idl", .source_line = 18, .structural_status = .integrated } },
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
