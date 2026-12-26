// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webidl.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/BufferSource",
    .name = "BufferSource",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webidl.idl",
    .source_line = 24,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .{ .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
