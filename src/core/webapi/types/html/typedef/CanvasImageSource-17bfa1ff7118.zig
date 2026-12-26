// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1329
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/CanvasImageSource",
    .name = "CanvasImageSource",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1329,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/3524e3120d9f0642ef4e3e22", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/HTMLOrSVGImageElement", .kind = .typedef, .native_kind = .typedef, .idl = "HTMLOrSVGImageElement", .name = "HTMLOrSVGImageElement", .nullable = false, .target = &.{ .id = "union/98ae4ff2dd0b4b67aa377156", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .{ .id = "webref/interface/HTMLVideoElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLVideoElement", .name = "HTMLVideoElement", .nullable = false }, .{ .id = "webref/interface/HTMLCanvasElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLCanvasElement", .name = "HTMLCanvasElement", .nullable = false }, .{ .id = "webref/interface/ImageBitmap", .kind = .interface, .native_kind = .reference, .idl = "ImageBitmap", .name = "ImageBitmap", .nullable = false }, .{ .id = "webref/interface/OffscreenCanvas", .kind = .interface, .native_kind = .reference, .idl = "OffscreenCanvas", .name = "OffscreenCanvas", .nullable = false }, .{ .id = "webref/interface/VideoFrame", .kind = .interface, .native_kind = .reference, .idl = "VideoFrame", .name = "VideoFrame", .nullable = false } } },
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
