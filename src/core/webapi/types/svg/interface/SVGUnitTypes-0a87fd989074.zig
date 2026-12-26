// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:185
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGUnitTypes",
    .name = "SVGUnitTypes",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 185,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGUnitTypes/constant/SVG_UNIT_TYPE_OBJECTBOUNDINGBOX/b5e363a868c9a7a2aead42a5", .name = "SVG_UNIT_TYPE_OBJECTBOUNDINGBOX", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_UNIT_TYPE_OBJECTBOUNDINGBOX\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 189, .structural_status = .integrated },
        structural.Member{ .id = "SVGUnitTypes/constant/SVG_UNIT_TYPE_UNKNOWN/974b21fa1697f649f450afea", .name = "SVG_UNIT_TYPE_UNKNOWN", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_UNIT_TYPE_UNKNOWN\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 187, .structural_status = .integrated },
        structural.Member{ .id = "SVGUnitTypes/constant/SVG_UNIT_TYPE_USERSPACEONUSE/8afce6b0220c3ad0e8f4066b", .name = "SVG_UNIT_TYPE_USERSPACEONUSE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_UNIT_TYPE_USERSPACEONUSE\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 188, .structural_status = .integrated }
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
