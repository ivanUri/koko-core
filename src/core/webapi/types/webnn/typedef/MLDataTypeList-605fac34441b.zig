// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:73
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/MLDataTypeList",
    .name = "MLDataTypeList",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 73,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "MLOperandDataType", .name = "MLOperandDataType", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
