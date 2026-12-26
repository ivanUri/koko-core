// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: attribution.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Attribution",
    .name = "Attribution",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "attribution.idl",
    .source_line = 22,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Attribution/attribute/aggregationServices/f9d0f73e2d3667d9e286990e", .name = "aggregationServices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"aggregationServices\",\"static\":false,\"special\":[],\"type\":\"AttributionAggregationServices\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AttributionAggregationServices", .kind = .interface, .native_kind = .reference, .idl = "AttributionAggregationServices", .name = "AttributionAggregationServices", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "attribution.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "Attribution/operation/measureConversion/b335bc2c577cf52835b6cf2b", .name = "measureConversion", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"measureConversion\",\"static\":false,\"special\":[],\"type\":\"Promise<AttributionConversionResult>\",\"returnType\":\"Promise<AttributionConversionResult>\",\"arguments\":[{\"type\":\"AttributionConversionOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AttributionConversionResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "AttributionConversionResult", .name = "AttributionConversionResult", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AttributionConversionResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "AttributionConversionResult", .name = "AttributionConversionResult", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/AttributionConversionOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "AttributionConversionOptions", .name = "AttributionConversionOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "attribution.idl", .source_line = 65, .structural_status = .integrated },
        structural.Member{ .id = "Attribution/operation/saveImpression/89612fb8ccb41df740cf249f", .name = "saveImpression", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"saveImpression\",\"static\":false,\"special\":[],\"type\":\"Promise<AttributionImpressionResult>\",\"returnType\":\"Promise<AttributionImpressionResult>\",\"arguments\":[{\"type\":\"AttributionImpressionOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AttributionImpressionResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "AttributionImpressionResult", .name = "AttributionImpressionResult", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AttributionImpressionResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "AttributionImpressionResult", .name = "AttributionImpressionResult", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/AttributionImpressionOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "AttributionImpressionOptions", .name = "AttributionImpressionOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "attribution.idl", .source_line = 40, .structural_status = .integrated }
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
