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
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/6f7a3e45220b8ecc17fce885", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUSampler", .kind = .interface, .native_kind = .reference, .idl = "GPUSampler", .name = "GPUSampler", .nullable = false }, .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .{ .id = "webref/interface/GPUTextureView", .kind = .interface, .native_kind = .reference, .idl = "GPUTextureView", .name = "GPUTextureView", .nullable = false }, .{ .id = "webref/interface/GPUBuffer", .kind = .interface, .native_kind = .reference, .idl = "GPUBuffer", .name = "GPUBuffer", .nullable = false }, .{ .id = "webref/dictionary/GPUBufferBinding", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUBufferBinding", .name = "GPUBufferBinding", .nullable = false }, .{ .id = "webref/interface/GPUExternalTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUExternalTexture", .name = "GPUExternalTexture", .nullable = false } } },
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
