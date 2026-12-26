// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ReadableStreamReader",
    .name = "ReadableStreamReader",
    .kind = .typedef,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/a92b762f010945e5dc1e5802", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/ReadableStreamDefaultReader", .kind = .interface, .native_kind = .reference, .idl = "ReadableStreamDefaultReader", .name = "ReadableStreamDefaultReader", .nullable = false }, .{ .id = "webref/interface/ReadableStreamBYOBReader", .kind = .interface, .native_kind = .reference, .idl = "ReadableStreamBYOBReader", .name = "ReadableStreamBYOBReader", .nullable = false } } },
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
