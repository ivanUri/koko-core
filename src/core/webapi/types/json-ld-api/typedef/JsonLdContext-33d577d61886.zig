// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:38
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/JsonLdContext",
    .name = "JsonLdContext",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 38,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/7f6aeb1d5dc43d280446634e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/JsonLdRecord", .kind = .typedef, .native_kind = .typedef, .idl = "JsonLdRecord", .name = "JsonLdRecord", .nullable = false, .target = &.{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false } }, .{ .id = "external/sequence<(JsonLdRecord or USVString)>or USVString", .kind = .external, .native_kind = .reference, .idl = "sequence<(JsonLdRecord or USVString)>or USVString", .name = "sequence<(JsonLdRecord or USVString)>or USVString", .nullable = false } } },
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
