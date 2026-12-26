// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations-2.idl:116
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AnimationPlaybackEventInit",
    .name = "AnimationPlaybackEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations-2.idl",
    .source_line = 116,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/AnimationPlaybackEventInit/dictionary-member/currentTime/8b2c85811780dafc01f02c72", .name = "currentTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"currentTime\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = true, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "web-animations-2.idl", .source_line = 117, .structural_status = .integrated },
        .{ .id = "dictionary/AnimationPlaybackEventInit/dictionary-member/timelineTime/413f534376b7278c7f45460a", .name = "timelineTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timelineTime\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = true, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "web-animations-2.idl", .source_line = 118, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
