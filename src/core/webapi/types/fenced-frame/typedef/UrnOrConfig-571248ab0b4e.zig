// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fenced-frame.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/UrnOrConfig",
    .name = "UrnOrConfig",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "fenced-frame.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "FencedFrameConfig", .name = "FencedFrameConfig", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
