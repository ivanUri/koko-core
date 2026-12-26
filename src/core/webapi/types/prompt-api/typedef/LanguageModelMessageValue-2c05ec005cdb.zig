// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:154
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/LanguageModelMessageValue",
    .name = "LanguageModelMessageValue",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 154,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/ec8b8097c48a7e3ec824ce9d", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/ImageBitmapSource", .kind = .typedef, .native_kind = .typedef, .idl = "ImageBitmapSource", .name = "ImageBitmapSource", .nullable = false, .target = &.{ .id = "union/502c63500b627b943bf324a9", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/interface/LanguageModelToolCall", .kind = .interface, .native_kind = .reference, .idl = "LanguageModelToolCall", .name = "LanguageModelToolCall", .nullable = false }, .{ .id = "webref/typedef/LanguageModelToolResponse", .kind = .typedef, .native_kind = .typedef, .idl = "LanguageModelToolResponse", .name = "LanguageModelToolResponse", .nullable = false, .target = &.{ .id = "union/99eeb716819a496e98a32448", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } } } },
    .values = &.{},
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .typedef,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
