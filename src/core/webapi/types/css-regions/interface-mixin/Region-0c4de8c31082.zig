// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-regions.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/Region",
    .name = "Region",
    .kind = .interface_mixin,
    .specification = "CSSOM",
    .source_file = "css-regions.idl",
    .source_line = 24,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "interface-mixin/Region/attribute/regionOverset/e1ce292e3e8386c5fba0c6d0", .name = "regionOverset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"regionOverset\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 25, .structural_status = .integrated },
        .{ .id = "interface-mixin/Region/operation/getRegionFlowRanges/427d9eb85014baefc0e3cb66", .name = "getRegionFlowRanges", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getRegionFlowRanges\",\"static\":false,\"special\":[],\"type\":\"sequence<Range>?\",\"returnType\":\"sequence<Range>?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Range", .name = "Range", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Range", .name = "Range", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 26, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
