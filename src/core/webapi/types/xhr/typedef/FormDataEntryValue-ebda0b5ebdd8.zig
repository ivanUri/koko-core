// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: xhr.idl:69
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/FormDataEntryValue",
    .name = "FormDataEntryValue",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "xhr.idl",
    .source_line = 69,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/9b22d31abcee7dff6097f9fc", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/File", .kind = .interface, .native_kind = .reference, .idl = "File", .name = "File", .nullable = false }, .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } },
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
