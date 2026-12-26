// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:203
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/XRWebGLRenderingContext",
    .name = "XRWebGLRenderingContext",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 203,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/16bcb50a56108a9d7e0a985f", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/WebGLRenderingContext", .kind = .interface, .native_kind = .reference, .idl = "WebGLRenderingContext", .name = "WebGLRenderingContext", .nullable = false }, .{ .id = "webref/interface/WebGL2RenderingContext", .kind = .interface, .native_kind = .reference, .idl = "WebGL2RenderingContext", .name = "WebGL2RenderingContext", .nullable = false } } },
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
