// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2633
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ImageDataSettings",
    .name = "ImageDataSettings",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2633,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/ImageDataSettings/dictionary-member/colorSpace/b3a88146d26fa24fe6ab995f", .name = "colorSpace", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpace\",\"static\":false,\"special\":[],\"type\":\"PredefinedColorSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "PredefinedColorSpace", .name = "PredefinedColorSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2634, .structural_status = .integrated },
        .{ .id = "dictionary/ImageDataSettings/dictionary-member/pixelFormat/516c35ba85eb3c06c54fa633", .name = "pixelFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pixelFormat\",\"static\":false,\"special\":[],\"type\":\"ImageDataPixelFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "ImageDataPixelFormat", .name = "ImageDataPixelFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"rgba-unorm8\"", .source_file = "html.idl", .source_line = 2635, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
