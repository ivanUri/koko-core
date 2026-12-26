// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: file-system-access.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/StartInDirectory",
    .name = "StartInDirectory",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "file-system-access.idl",
    .source_line = 35,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/5948508a756a9625709c3c0d", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/enum/WellKnownDirectory", .kind = .@"enum", .native_kind = .@"enum", .idl = "WellKnownDirectory", .name = "WellKnownDirectory", .nullable = false }, .{ .id = "webref/interface/FileSystemHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemHandle", .name = "FileSystemHandle", .nullable = false } } },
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
