// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:191
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/SVGTests",
    .name = "SVGTests",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 191,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/SVGTests/attribute/requiredExtensions/d8fad80d5ea170c729b5b028", .name = "requiredExtensions", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"requiredExtensions\",\"static\":false,\"special\":[],\"type\":\"SVGStringList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGStringList", .kind = .interface, .native_kind = .reference, .idl = "SVGStringList", .name = "SVGStringList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/SVGTests/attribute/systemLanguage/679bea6f3e538cc4d41d74e0", .name = "systemLanguage", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"systemLanguage\",\"static\":false,\"special\":[],\"type\":\"SVGStringList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGStringList", .kind = .interface, .native_kind = .reference, .idl = "SVGStringList", .name = "SVGStringList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 193, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
