// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: picture-in-picture.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PictureInPictureEventInit",
    .name = "PictureInPictureEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "picture-in-picture.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/PictureInPictureEventInit/dictionary-member/pictureInPictureWindow/399ef06bd17ef1d8bb12af41", .name = "pictureInPictureWindow", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pictureInPictureWindow\",\"static\":false,\"special\":[],\"type\":\"PictureInPictureWindow\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/PictureInPictureWindow", .kind = .interface, .native_kind = .reference, .idl = "PictureInPictureWindow", .name = "PictureInPictureWindow", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "picture-in-picture.idl", .source_line = 40, .structural_status = .integrated }},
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
