// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:569
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/MediaProvider",
    .name = "MediaProvider",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 569,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/62718af16485f3983dd6d3ad", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaStream", .kind = .interface, .native_kind = .reference, .idl = "MediaStream", .name = "MediaStream", .nullable = false }, .{ .id = "webref/interface/MediaSource", .kind = .interface, .native_kind = .reference, .idl = "MediaSource", .name = "MediaSource", .nullable = false }, .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false } } },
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
