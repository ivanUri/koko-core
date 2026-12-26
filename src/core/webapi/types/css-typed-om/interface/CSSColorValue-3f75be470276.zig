// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:351
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSColorValue",
    .name = "CSSColorValue",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 351,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSStyleValue",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "CSSColorValue/operation/parse/6380e44c06e6584f92900379", .name = "parse", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"parse\",\"static\":true,\"special\":[],\"type\":\"(CSSColorValue or CSSStyleValue)\",\"returnType\":\"(CSSColorValue or CSSStyleValue)\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/cdc2217bf8e8424511cd9e0d", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSColorValue", .kind = .interface, .native_kind = .reference, .idl = "CSSColorValue", .name = "CSSColorValue", .nullable = false }, .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .return_type = .{ .id = "union/55de2464c4a1f906d4edca41", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSColorValue", .kind = .interface, .native_kind = .reference, .idl = "CSSColorValue", .name = "CSSColorValue", .nullable = false }, .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .arguments = &.{.{ .name = "cssText", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 352, .structural_status = .integrated }},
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
