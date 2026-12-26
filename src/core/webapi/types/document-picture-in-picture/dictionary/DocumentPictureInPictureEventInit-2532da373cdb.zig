// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: document-picture-in-picture.idl:33
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DocumentPictureInPictureEventInit",
    .name = "DocumentPictureInPictureEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "document-picture-in-picture.idl",
    .source_line = 33,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/DocumentPictureInPictureEventInit/dictionary-member/window/398c63984a36b0d0a98ea5b2", .name = "window", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"window\",\"static\":false,\"special\":[],\"type\":\"Window\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "document-picture-in-picture.idl", .source_line = 34, .structural_status = .integrated }},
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
