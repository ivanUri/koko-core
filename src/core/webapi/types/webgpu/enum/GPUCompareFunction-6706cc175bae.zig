// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:481
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/GPUCompareFunction",
    .name = "GPUCompareFunction",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 481,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "never", "less", "equal", "less-equal", "greater", "not-equal", "greater-equal", "always" },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .@"enum",
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
