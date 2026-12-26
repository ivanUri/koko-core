// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-fonts.idl:49
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSFontFeatureValuesRule",
    .name = "CSSFontFeatureValuesRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-fonts.idl",
    .source_line = 49,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/annotation/0c9bc957b9584843da328895", .name = "annotation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"annotation\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/characterVariant/a7d205246b509d2c95f8c96e", .name = "characterVariant", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"characterVariant\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/fontFamily/62b49c2ffcef10b0eb53a8ba", .name = "fontFamily", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fontFamily\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/historicalForms/797e9168297185b15b81ceec", .name = "historicalForms", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"historicalForms\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/ornaments/4e35970c3f7692d09d4c7189", .name = "ornaments", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ornaments\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/styleset/f1b595cb5c58634a2b6e3361", .name = "styleset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"styleset\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/stylistic/37dc58c834899f2b5c7825fb", .name = "stylistic", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"stylistic\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "CSSFontFeatureValuesRule/attribute/swash/c46cc55e87cf0c84749120f5", .name = "swash", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"swash\",\"static\":false,\"special\":[],\"type\":\"CSSFontFeatureValuesMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSFontFeatureValuesMap", .kind = .interface, .native_kind = .reference, .idl = "CSSFontFeatureValuesMap", .name = "CSSFontFeatureValuesMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-fonts.idl", .source_line = 54, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
