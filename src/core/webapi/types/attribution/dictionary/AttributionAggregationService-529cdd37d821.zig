// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: attribution.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AttributionAggregationService",
    .name = "AttributionAggregationService",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "attribution.idl",
    .source_line = 12,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/AttributionAggregationService/dictionary-member/protocol/f59dd2ac1f9f67504167a7d3", .name = "protocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"AttributionAggregationProtocol\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/AttributionAggregationProtocol", .kind = .@"enum", .native_kind = .@"enum", .idl = "AttributionAggregationProtocol", .name = "AttributionAggregationProtocol", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "attribution.idl", .source_line = 13, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
