// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2518
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/SanitizerElement",
    .name = "SanitizerElement",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2518,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/8ac9115901a0ec9a0d7b77b0", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/dictionary/SanitizerElementNamespace", .kind = .dictionary, .native_kind = .dictionary, .idl = "SanitizerElementNamespace", .name = "SanitizerElementNamespace", .nullable = false } } },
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
