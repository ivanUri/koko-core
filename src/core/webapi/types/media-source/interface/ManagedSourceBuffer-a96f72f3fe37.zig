// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-source.idl:106
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ManagedSourceBuffer",
    .name = "ManagedSourceBuffer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "media-source.idl",
    .source_line = 106,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "SourceBuffer",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "ManagedSourceBuffer/attribute/onbufferedchange/fbee874c6ba8a0089bc577db", .name = "onbufferedchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onbufferedchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 107, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
