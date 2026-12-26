// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1326
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/HTMLOrSVGImageElement",
    .name = "HTMLOrSVGImageElement",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1326,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/98ae4ff2dd0b4b67aa377156", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/HTMLImageElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLImageElement", .name = "HTMLImageElement", .nullable = false }, .{ .id = "webref/interface/SVGImageElement", .kind = .interface, .native_kind = .reference, .idl = "SVGImageElement", .name = "SVGImageElement", .nullable = false } } },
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
