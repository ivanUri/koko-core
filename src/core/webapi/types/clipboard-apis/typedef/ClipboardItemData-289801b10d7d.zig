// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: clipboard-apis.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ClipboardItemData",
    .name = "ClipboardItemData",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "clipboard-apis.idl",
    .source_line = 32,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
