// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:190
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/RouterSource",
    .name = "RouterSource",
    .kind = .typedef,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 190,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RouterSourceDict", .name = "RouterSourceDict", .nullable = false }, .{ .kind = .enum, .native_kind = .enum, .idl = "RouterSourceEnum", .name = "RouterSourceEnum", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
