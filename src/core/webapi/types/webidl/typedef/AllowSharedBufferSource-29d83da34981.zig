// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webidl.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/AllowSharedBufferSource",
    .name = "AllowSharedBufferSource",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webidl.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .{ .kind = .external, .native_kind = .reference, .idl = "SharedArrayBuffer or[AllowShared]ArrayBufferView", .name = "SharedArrayBuffer or[AllowShared]ArrayBufferView", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
