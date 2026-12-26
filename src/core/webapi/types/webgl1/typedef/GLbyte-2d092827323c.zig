// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgl1.idl:9
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/GLbyte",
    .name = "GLbyte",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webgl1.idl",
    .source_line = 9,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "builtin/byte", .kind = .builtin, .native_kind = .i8, .idl = "byte", .name = "byte", .nullable = false },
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
