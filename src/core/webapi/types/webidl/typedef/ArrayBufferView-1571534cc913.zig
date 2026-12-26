// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webidl.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ArrayBufferView",
    .name = "ArrayBufferView",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webidl.idl",
    .source_line = 19,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .reference, .idl = "Int8Array", .name = "Int8Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Int16Array", .name = "Int16Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Int32Array", .name = "Int32Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Uint16Array", .name = "Uint16Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Uint32Array", .name = "Uint32Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Uint8ClampedArray", .name = "Uint8ClampedArray", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "BigInt64Array", .name = "BigInt64Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "BigUint64Array", .name = "BigUint64Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Float16Array", .name = "Float16Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "Float64Array", .name = "Float64Array", .nullable = false }, .{ .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
