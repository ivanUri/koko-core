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
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .{ .id = "webref/typedef/ArrayBufferView", .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = &.{ .id = "union/95c0345be9e62b578599f5e1", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } } } },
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
