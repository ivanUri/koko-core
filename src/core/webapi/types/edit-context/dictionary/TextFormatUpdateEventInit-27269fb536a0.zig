// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:79
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TextFormatUpdateEventInit",
    .name = "TextFormatUpdateEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 79,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TextFormatUpdateEventInit/dictionary-member/textFormats/99507d26eac32ea88ae65a44", .name = "textFormats", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textFormats\",\"static\":false,\"special\":[],\"type\":\"sequence<TextFormat>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/TextFormat", .kind = .interface, .native_kind = .reference, .idl = "TextFormat", .name = "TextFormat", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "edit-context.idl", .source_line = 80, .structural_status = .integrated }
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
