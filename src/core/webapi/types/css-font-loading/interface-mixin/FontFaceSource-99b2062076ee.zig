// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-font-loading.idl:128
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/FontFaceSource",
    .name = "FontFaceSource",
    .kind = .interface_mixin,
    .specification = "CSSOM",
    .source_file = "css-font-loading.idl",
    .source_line = 128,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/FontFaceSource/attribute/fonts/c42823b5de165f4e262a0913", .name = "fonts", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fonts\",\"static\":false,\"special\":[],\"type\":\"FontFaceSet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/FontFaceSet", .kind = .interface, .native_kind = .reference, .idl = "FontFaceSet", .name = "FontFaceSet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 129, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
