// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:91
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/PushMessageDataInit",
    .name = "PushMessageDataInit",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 91,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
