// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:128
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSMathProduct",
    .name = "CSSMathProduct",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 128,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSMathValue",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "CSSMathProduct/attribute/values/4bac2dac1e866ebfda0d330d", .name = "values", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"values\",\"static\":false,\"special\":[],\"type\":\"CSSNumericArray\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericArray", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericArray", .name = "CSSNumericArray", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 130, .structural_status = .integrated }, structural.Member{ .id = "CSSMathProduct/constructor/constructor/bd70210ed28a714f04ef0433", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSNumberish\",\"optional\":false,\"variadic\":true,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{.{ .name = "args", .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = true, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 129, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
