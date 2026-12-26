// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: trusted-types.idl:66
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/CreateParserOptionsCallback",
    .name = "CreateParserOptionsCallback",
    .kind = .callback,
    .specification = "OTHER",
    .source_file = "trusted-types.idl",
    .source_line = 66,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "webref/dictionary/SetHTMLUnsafeOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SetHTMLUnsafeOptions", .name = "SetHTMLUnsafeOptions", .nullable = true },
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
    .kind = .callback,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
