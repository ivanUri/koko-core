// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: clipboard-apis.idl:49
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ClipboardItemOptions",
    .name = "ClipboardItemOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "clipboard-apis.idl",
    .source_line = 49,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/ClipboardItemOptions/dictionary-member/presentationStyle/d062226d27ea1fd39e65d1fd", .name = "presentationStyle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"presentationStyle\",\"static\":false,\"special\":[],\"type\":\"PresentationStyle\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PresentationStyle", .kind = .@"enum", .native_kind = .@"enum", .idl = "PresentationStyle", .name = "PresentationStyle", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"unspecified\"", .source_file = "clipboard-apis.idl", .source_line = 50, .structural_status = .integrated }},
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
