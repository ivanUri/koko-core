// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: audio-session.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AudioSession",
    .name = "AudioSession",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "audio-session.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "AudioSession/attribute/onstatechange/da9e82ebc30423ab3ab3e129", .name = "onstatechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onstatechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = .{ .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "audio-session.idl", .source_line = 11, .structural_status = .integrated },
        .{ .id = "AudioSession/attribute/state/374014d2031e0a2d77d22fa1", .name = "state", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"AudioSessionState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "AudioSessionState", .name = "AudioSessionState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "audio-session.idl", .source_line = 10, .structural_status = .integrated },
        .{ .id = "AudioSession/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"AudioSessionType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "AudioSessionType", .name = "AudioSessionType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "audio-session.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
