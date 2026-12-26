// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:583
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/GPUBindingResource",
    .name = "GPUBindingResource",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 583,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "GPUSampler", .name = "GPUSampler", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "GPUTextureView", .name = "GPUTextureView", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "GPUBuffer", .name = "GPUBuffer", .nullable = false }, .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUBufferBinding", .name = "GPUBufferBinding", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "GPUExternalTexture", .name = "GPUExternalTexture", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
