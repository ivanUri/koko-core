// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AnimationTimeline",
    .name = "AnimationTimeline",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "AnimationTimeline/attribute/currentTime/516ec62135ffa58573261828", .name = "currentTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"currentTime\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = true, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 8, .structural_status = .integrated },
        .{ .id = "AnimationTimeline/attribute/duration/9eab9771858f8c33dbfb7824", .name = "duration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = true, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 9, .structural_status = .integrated },
        .{ .id = "AnimationTimeline/operation/play/42d5724b31772f700b42994a", .name = "play", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"play\",\"static\":false,\"special\":[],\"type\":\"Animation\",\"returnType\":\"Animation\",\"arguments\":[{\"type\":\"AnimationEffect?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false }, .return_type = .{ .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false }, .arguments = &.{ .{ .name = "effect", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "AnimationEffect", .name = "AnimationEffect", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 10, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
