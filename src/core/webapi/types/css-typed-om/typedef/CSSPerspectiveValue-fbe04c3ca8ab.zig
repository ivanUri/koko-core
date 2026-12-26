// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:273
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/CSSPerspectiveValue",
    .name = "CSSPerspectiveValue",
    .kind = .typedef,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 273,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/91691dca1e9fe0071108f0a6", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .{ .id = "webref/typedef/CSSKeywordish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSKeywordish", .name = "CSSKeywordish", .nullable = false, .target = &.{ .id = "union/77314ea41cd78b50c54d0e37", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } } } },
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
