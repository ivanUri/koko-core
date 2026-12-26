// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:109
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/ValueType",
    .name = "ValueType",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 109,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "i32", "i64", "f32", "f64", "v128", "externref", "anyfunc" },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .@"enum",
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
