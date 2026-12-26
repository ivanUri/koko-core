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
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "WebGLRenderingContext", .name = "WebGLRenderingContext", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "WebGL2RenderingContext", .name = "WebGL2RenderingContext", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
