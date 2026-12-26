// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1369
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/GPUExtent3D",
    .name = "GPUExtent3D",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1369,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .external, .native_kind = .reference, .idl = "sequence<GPUIntegerCoordinate>or GPUExtent3DDict", .name = "sequence<GPUIntegerCoordinate>or GPUExtent3DDict", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
