// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-font-loading.idl:63
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FontFaceVariations",
    .name = "FontFaceVariations",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-font-loading.idl",
    .source_line = 63,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "FontFaceVariations/setlike/anonymous/71edd66b8fa5c1be82c31cc0", .name = "setlike", .kind = .setlike, .signature = "{\"kind\":\"setlike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"FontFaceVariationAxis\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/FontFaceVariationAxis", .kind = .interface, .native_kind = .reference, .idl = "FontFaceVariationAxis", .name = "FontFaceVariationAxis", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 64, .structural_status = .integrated }},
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
