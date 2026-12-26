// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/JsonLd",
    .name = "JsonLd",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 10,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{"JsonLd"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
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
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
