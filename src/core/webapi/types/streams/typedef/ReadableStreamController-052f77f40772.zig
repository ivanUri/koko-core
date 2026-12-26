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
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/da707d725b5322c3930986b9", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/ReadableStreamDefaultController", .kind = .interface, .native_kind = .reference, .idl = "ReadableStreamDefaultController", .name = "ReadableStreamDefaultController", .nullable = false }, .{ .id = "webref/interface/ReadableByteStreamController", .kind = .interface, .native_kind = .reference, .idl = "ReadableByteStreamController", .name = "ReadableByteStreamController", .nullable = false } } },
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
