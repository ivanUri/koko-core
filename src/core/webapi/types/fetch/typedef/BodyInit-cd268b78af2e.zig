// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fetch.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/BodyInit",
    .name = "BodyInit",
    .kind = .typedef,
    .specification = "FETCH",
    .source_file = "fetch.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "ReadableStream", .name = "ReadableStream", .nullable = false }, .{ .kind = .typedef, .native_kind = .typedef, .idl = "XMLHttpRequestBodyInit", .name = "XMLHttpRequestBodyInit", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
