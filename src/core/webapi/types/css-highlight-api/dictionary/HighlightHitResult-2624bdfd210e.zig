// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-highlight-api.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HighlightHitResult",
    .name = "HighlightHitResult",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-highlight-api.idl",
    .source_line = 34,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HighlightHitResult/dictionary-member/highlight/bc93916d54ed74dbd0e5f501", .name = "highlight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"highlight\",\"static\":false,\"special\":[],\"type\":\"Highlight\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Highlight", .kind = .interface, .native_kind = .reference, .idl = "Highlight", .name = "Highlight", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HighlightHitResult/dictionary-member/ranges/03d0bcea7f2e21b880cbd35a", .name = "ranges", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ranges\",\"static\":false,\"special\":[],\"type\":\"sequence<AbstractRange>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/AbstractRange", .kind = .interface, .native_kind = .reference, .idl = "AbstractRange", .name = "AbstractRange", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 36, .structural_status = .integrated }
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
