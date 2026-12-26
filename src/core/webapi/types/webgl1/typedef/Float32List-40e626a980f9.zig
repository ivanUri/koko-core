// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgl1.idl:93
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/Float32List",
    .name = "Float32List",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webgl1.idl",
    .source_line = 93,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/770eae68a4077fdf8e3e10c5", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "external/[AllowShared]Float32Array", .kind = .external, .native_kind = .reference, .idl = "[AllowShared]Float32Array", .name = "[AllowShared]Float32Array", .nullable = false }, .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } },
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
