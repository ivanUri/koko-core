// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1355
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/GPUOrigin2D",
    .name = "GPUOrigin2D",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1355,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .external, .native_kind = .reference, .idl = "sequence<GPUIntegerCoordinate>or GPUOrigin2DDict", .name = "sequence<GPUIntegerCoordinate>or GPUOrigin2DDict", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
