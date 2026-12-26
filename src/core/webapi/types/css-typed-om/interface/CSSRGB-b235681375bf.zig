// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:361
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSRGB",
    .name = "CSSRGB",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 361,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSColorValue",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "CSSRGB/attribute/alpha/780987f333aec2fa13e9724d", .name = "alpha", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"CSSColorPercent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 366, .structural_status = .integrated },
        .{ .id = "CSSRGB/attribute/b/96cac83f7d119df30998ae37", .name = "b", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"b\",\"static\":false,\"special\":[],\"type\":\"CSSColorRGBComp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorRGBComp", .name = "CSSColorRGBComp", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 365, .structural_status = .integrated },
        .{ .id = "CSSRGB/attribute/g/d6e1c64f3e18074fb4e77a9c", .name = "g", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"g\",\"static\":false,\"special\":[],\"type\":\"CSSColorRGBComp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorRGBComp", .name = "CSSColorRGBComp", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 364, .structural_status = .integrated },
        .{ .id = "CSSRGB/attribute/r/afb76f71c2867e4e8f0791f3", .name = "r", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"r\",\"static\":false,\"special\":[],\"type\":\"CSSColorRGBComp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorRGBComp", .name = "CSSColorRGBComp", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 363, .structural_status = .integrated },
        .{ .id = "CSSRGB/constructor/constructor/dd3ffd9fbcd44fa69ebf1d76", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSColorRGBComp\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorRGBComp\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorRGBComp\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorPercent\",\"optional\":true,\"variadic\":false,\"default\":\"1\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "r", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorRGBComp", .name = "CSSColorRGBComp", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "g", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorRGBComp", .name = "CSSColorRGBComp", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "b", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorRGBComp", .name = "CSSColorRGBComp", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "alpha", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = true, .variadic = false, .default_value = "1", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 362, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
