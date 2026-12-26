// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-source.idl:85
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ManagedMediaSource",
    .name = "ManagedMediaSource",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "media-source.idl",
    .source_line = 85,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "MediaSource",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ManagedMediaSource/attribute/onendstreaming/d1c7d0f2a0779a17b854d57f", .name = "onendstreaming", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onendstreaming\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "ManagedMediaSource/attribute/onstartstreaming/41ab8bb474d6adca78cd6d67", .name = "onstartstreaming", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onstartstreaming\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "ManagedMediaSource/attribute/streaming/80db63188e8695f56172d2d8", .name = "streaming", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"streaming\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "ManagedMediaSource/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 86, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
