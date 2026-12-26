// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-extensions.idl:241
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HTMLMediaStreamConstraints",
    .name = "HTMLMediaStreamConstraints",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediacapture-extensions.idl",
    .source_line = 241,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/HTMLMediaStreamConstraints/dictionary-member/audio/0964ababc1810f0bdab6ec5f", .name = "audio", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audio\",\"static\":false,\"special\":[],\"type\":\"MediaTrackConstraintSet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaTrackConstraintSet", .name = "MediaTrackConstraintSet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 243, .structural_status = .integrated },
        .{ .id = "dictionary/HTMLMediaStreamConstraints/dictionary-member/video/4f6fa71b7c6d3c05a4cbc81a", .name = "video", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"video\",\"static\":false,\"special\":[],\"type\":\"MediaTrackConstraintSet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaTrackConstraintSet", .name = "MediaTrackConstraintSet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 242, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
