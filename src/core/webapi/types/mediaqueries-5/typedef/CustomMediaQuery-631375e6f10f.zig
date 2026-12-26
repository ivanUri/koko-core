// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediaqueries-5.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/CustomMediaQuery",
    .name = "CustomMediaQuery",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "mediaqueries-5.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/d23d1cb81a77c99319255b64", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaList", .kind = .interface, .native_kind = .reference, .idl = "MediaList", .name = "MediaList", .nullable = false }, .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } },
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
