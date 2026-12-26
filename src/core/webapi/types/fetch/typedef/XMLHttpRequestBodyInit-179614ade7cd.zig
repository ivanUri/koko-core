// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fetch.idl:21
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/XMLHttpRequestBodyInit",
    .name = "XMLHttpRequestBodyInit",
    .kind = .typedef,
    .specification = "FETCH",
    .source_file = "fetch.idl",
    .source_line = 21,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/1bdf40e276ae336a0186baa0", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .{ .id = "webref/interface/FormData", .kind = .interface, .native_kind = .reference, .idl = "FormData", .name = "FormData", .nullable = false }, .{ .id = "webref/interface/URLSearchParams", .kind = .interface, .native_kind = .reference, .idl = "URLSearchParams", .name = "URLSearchParams", .nullable = false }, .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } },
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
