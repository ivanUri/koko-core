// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:55
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ReadableStreamController",
    .name = "ReadableStreamController",
    .kind = .typedef,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 55,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "ReadableStreamDefaultController", .name = "ReadableStreamDefaultController", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "ReadableByteStreamController", .name = "ReadableByteStreamController", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
