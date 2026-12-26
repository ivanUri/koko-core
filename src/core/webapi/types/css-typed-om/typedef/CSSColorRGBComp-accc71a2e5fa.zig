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
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .{ .id = "webref/typedef/CSSKeywordish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSKeywordish", .name = "CSSKeywordish", .nullable = false, .target = &.{ .id = "union/77314ea41cd78b50c54d0e37", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } } } },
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
