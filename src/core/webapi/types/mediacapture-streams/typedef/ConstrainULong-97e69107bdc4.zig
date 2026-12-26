// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:247
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ConstrainULong",
    .name = "ConstrainULong",
    .kind = .typedef,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 247,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/653acccb27a13b84e4b35b90", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "external/[Clamp]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[Clamp]unsigned long", .name = "[Clamp]unsigned long", .nullable = false }, .{ .id = "webref/dictionary/ConstrainULongRange", .kind = .dictionary, .native_kind = .dictionary, .idl = "ConstrainULongRange", .name = "ConstrainULongRange", .nullable = false } } },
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
