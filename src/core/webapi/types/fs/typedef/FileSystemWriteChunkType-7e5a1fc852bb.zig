// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fs.idl:68
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/FileSystemWriteChunkType",
    .name = "FileSystemWriteChunkType",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "fs.idl",
    .source_line = 68,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "WriteParams", .name = "WriteParams", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
