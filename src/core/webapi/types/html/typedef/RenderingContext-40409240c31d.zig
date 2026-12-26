// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1308
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/RenderingContext",
    .name = "RenderingContext",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1308,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/87f029215473d94f2fc22468", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/CanvasRenderingContext2D", .kind = .interface, .native_kind = .reference, .idl = "CanvasRenderingContext2D", .name = "CanvasRenderingContext2D", .nullable = false }, .{ .id = "webref/interface/ImageBitmapRenderingContext", .kind = .interface, .native_kind = .reference, .idl = "ImageBitmapRenderingContext", .name = "ImageBitmapRenderingContext", .nullable = false }, .{ .id = "webref/interface/WebGLRenderingContext", .kind = .interface, .native_kind = .reference, .idl = "WebGLRenderingContext", .name = "WebGLRenderingContext", .nullable = false }, .{ .id = "webref/interface/WebGL2RenderingContext", .kind = .interface, .native_kind = .reference, .idl = "WebGL2RenderingContext", .name = "WebGL2RenderingContext", .nullable = false }, .{ .id = "webref/interface/GPUCanvasContext", .kind = .interface, .native_kind = .reference, .idl = "GPUCanvasContext", .name = "GPUCanvasContext", .nullable = false } } },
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
