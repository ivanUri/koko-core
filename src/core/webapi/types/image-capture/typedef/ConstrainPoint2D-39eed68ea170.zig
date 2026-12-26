// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: image-capture.idl:148
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ConstrainPoint2D",
    .name = "ConstrainPoint2D",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "image-capture.idl",
    .source_line = 148,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/88c49c2b4cc2c2f3342b095e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{.{ .id = "external/sequence<Point2D>or ConstrainPoint2DParameters", .kind = .external, .native_kind = .reference, .idl = "sequence<Point2D>or ConstrainPoint2DParameters", .name = "sequence<Point2D>or ConstrainPoint2DParameters", .nullable = false }} },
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
