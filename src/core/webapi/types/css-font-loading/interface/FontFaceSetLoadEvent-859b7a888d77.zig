// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-font-loading.idl:94
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FontFaceSetLoadEvent",
    .name = "FontFaceSetLoadEvent",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-font-loading.idl",
    .source_line = 94,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "FontFaceSetLoadEvent/attribute/fontfaces/62cefabb6de242235ce9189a", .name = "fontfaces", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fontfaces\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<FontFace>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "FontFace", .name = "FontFace", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 96, .structural_status = .integrated },
        .{ .id = "FontFaceSetLoadEvent/constructor/constructor/447f65dfcc4382d9c96077ae", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FontFaceSetLoadEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "FontFaceSetLoadEventInit", .name = "FontFaceSetLoadEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 95, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
