// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1580
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ImageBitmapRenderingContext",
    .name = "ImageBitmapRenderingContext",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1580,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "ImageBitmapRenderingContext/attribute/canvas/79b330a2ad21da8ced290f28", .name = "canvas", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"canvas\",\"static\":false,\"special\":[],\"type\":\"(HTMLCanvasElement or OffscreenCanvas)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/65bf86f632fae8ecedc50101", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/HTMLCanvasElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLCanvasElement", .name = "HTMLCanvasElement", .nullable = false }, .{ .id = "webref/interface/OffscreenCanvas", .kind = .interface, .native_kind = .reference, .idl = "OffscreenCanvas", .name = "OffscreenCanvas", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1581, .structural_status = .integrated }, structural.Member{ .id = "ImageBitmapRenderingContext/operation/transferFromImageBitmap/9fe243ce82c52b9d1ebf36b9", .name = "transferFromImageBitmap", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"transferFromImageBitmap\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"ImageBitmap?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{.{ .name = "bitmap", .type = .{ .id = "webref/interface/ImageBitmap", .kind = .interface, .native_kind = .reference, .idl = "ImageBitmap", .name = "ImageBitmap", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "html.idl", .source_line = 1582, .structural_status = .integrated } },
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
