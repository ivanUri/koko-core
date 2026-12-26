// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediaqueries-5.idl:9
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSCustomMediaRule",
    .name = "CSSCustomMediaRule",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediaqueries-5.idl",
    .source_line = 9,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "CSSCustomMediaRule/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 10, .structural_status = .integrated }, structural.Member{ .id = "CSSCustomMediaRule/attribute/query/d9386d3f8c3d229e4df4d70e", .name = "query", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"CustomMediaQuery\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CustomMediaQuery", .kind = .typedef, .native_kind = .typedef, .idl = "CustomMediaQuery", .name = "CustomMediaQuery", .nullable = false, .target = &.{ .id = "union/d23d1cb81a77c99319255b64", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediaqueries-5.idl", .source_line = 11, .structural_status = .integrated } },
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
