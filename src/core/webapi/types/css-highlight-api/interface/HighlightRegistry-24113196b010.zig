// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-highlight-api.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HighlightRegistry",
    .name = "HighlightRegistry",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-highlight-api.idl",
    .source_line = 26,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HighlightRegistry/maplike/anonymous/e03a6be1254ef3344c724e7f", .name = "maplike", .kind = .maplike, .signature = "{\"kind\":\"maplike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"DOMString,Highlight\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/DOMString,Highlight", .kind = .external, .native_kind = .reference, .idl = "DOMString,Highlight", .name = "DOMString,Highlight", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "HighlightRegistry/operation/highlightsFromPoint/0c47e8331162da0de2e187f1", .name = "highlightsFromPoint", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"highlightsFromPoint\",\"static\":false,\"special\":[],\"type\":\"sequence<HighlightHitResult>\",\"returnType\":\"sequence<HighlightHitResult>\",\"arguments\":[{\"type\":\"float\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"float\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"HighlightsFromPointOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HighlightHitResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "HighlightHitResult", .name = "HighlightHitResult", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HighlightHitResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "HighlightHitResult", .name = "HighlightHitResult", .nullable = false } } }, .arguments = &.{ .{ .name = "x", .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "y", .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/HighlightsFromPointOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "HighlightsFromPointOptions", .name = "HighlightsFromPointOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 31, .structural_status = .integrated }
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
