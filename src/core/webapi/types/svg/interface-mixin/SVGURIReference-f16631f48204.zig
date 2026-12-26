// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:199
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/SVGURIReference",
    .name = "SVGURIReference",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 199,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "interface-mixin/SVGURIReference/attribute/href/5c5e538a90495ceb2e8e72a5", .name = "href", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"href\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedString", .name = "SVGAnimatedString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 200, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
