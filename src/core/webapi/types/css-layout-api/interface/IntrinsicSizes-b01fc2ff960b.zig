// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:53
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IntrinsicSizes",
    .name = "IntrinsicSizes",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 53,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "LayoutWorklet" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "IntrinsicSizes/attribute/maxContentSize/32e3d0a5c510a9095019ab2c", .name = "maxContentSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maxContentSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 55, .structural_status = .integrated },
        .{ .id = "IntrinsicSizes/attribute/minContentSize/94c1076627ee30cc1d96ce13", .name = "minContentSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"minContentSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 54, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
