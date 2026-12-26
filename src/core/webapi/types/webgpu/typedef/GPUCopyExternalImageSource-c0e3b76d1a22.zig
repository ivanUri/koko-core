// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:940
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/GPUCopyExternalImageSource",
    .name = "GPUCopyExternalImageSource",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 940,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/7b4950eb4e9d9456359f8e92", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/ImageBitmap", .kind = .interface, .native_kind = .reference, .idl = "ImageBitmap", .name = "ImageBitmap", .nullable = false }, .{ .id = "webref/interface/ImageData", .kind = .interface, .native_kind = .reference, .idl = "ImageData", .name = "ImageData", .nullable = false }, .{ .id = "webref/interface/HTMLImageElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLImageElement", .name = "HTMLImageElement", .nullable = false }, .{ .id = "webref/interface/HTMLVideoElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLVideoElement", .name = "HTMLVideoElement", .nullable = false }, .{ .id = "webref/interface/VideoFrame", .kind = .interface, .native_kind = .reference, .idl = "VideoFrame", .name = "VideoFrame", .nullable = false }, .{ .id = "webref/interface/HTMLCanvasElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLCanvasElement", .name = "HTMLCanvasElement", .nullable = false }, .{ .id = "webref/interface/OffscreenCanvas", .kind = .interface, .native_kind = .reference, .idl = "OffscreenCanvas", .name = "OffscreenCanvas", .nullable = false } } },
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
