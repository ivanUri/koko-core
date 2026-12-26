// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_disjoint_timer_query.idl:9
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebGLTimerQueryEXT",
    .name = "WebGLTimerQueryEXT",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_disjoint_timer_query.idl",
    .source_line = 9,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "WebGLObject",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
