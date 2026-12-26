// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:36
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/JsonLdInput",
    .name = "JsonLdInput",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 36,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "JsonLdRecord", .name = "JsonLdRecord", .nullable = false, .target = .{ .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false } }, .{ .kind = .external, .native_kind = .reference, .idl = "sequence<JsonLdRecord>or USVString", .name = "sequence<JsonLdRecord>or USVString", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "RemoteDocument", .name = "RemoteDocument", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
