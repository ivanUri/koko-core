// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-font-loading.idl:89
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FontFaceSetLoadEventInit",
    .name = "FontFaceSetLoadEventInit",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-font-loading.idl",
    .source_line = 89,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FontFaceSetLoadEventInit/dictionary-member/fontfaces/3b7fa4bd6283b111e8526a0a", .name = "fontfaces", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fontfaces\",\"static\":false,\"special\":[],\"type\":\"sequence<FontFace>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/FontFace", .kind = .interface, .native_kind = .reference, .idl = "FontFace", .name = "FontFace", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "css-font-loading.idl", .source_line = 90, .structural_status = .integrated }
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
