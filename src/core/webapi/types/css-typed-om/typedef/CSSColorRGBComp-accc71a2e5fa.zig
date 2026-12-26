// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:355
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/CSSColorRGBComp",
    .name = "CSSColorRGBComp",
    .kind = .typedef,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 355,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSKeywordish", .name = "CSSKeywordish", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
