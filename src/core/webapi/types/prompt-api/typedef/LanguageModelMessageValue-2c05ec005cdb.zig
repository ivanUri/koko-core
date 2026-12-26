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
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "ImageBitmapSource", .name = "ImageBitmapSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "LanguageModelToolCall", .name = "LanguageModelToolCall", .nullable = false }, .{ .kind = .typedef, .native_kind = .typedef, .idl = "LanguageModelToolResponse", .name = "LanguageModelToolResponse", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
