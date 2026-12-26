// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:116
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSImportRule",
    .name = "CSSImportRule",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 116,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSImportRule/attribute/href/5c5e538a90495ceb2e8e72a5", .name = "href", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"href\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "CSSImportRule/attribute/layerName/6ca5af334af2f19545bae501", .name = "layerName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"layerName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 102, .structural_status = .integrated },
        structural.Member{ .id = "CSSImportRule/attribute/media/5072922c0c7ecaa80cba59df", .name = "media", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"media\",\"static\":false,\"special\":[],\"type\":\"stylesheets : : MediaList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/stylesheets : : MediaList", .kind = .external, .native_kind = .reference, .idl = "stylesheets : : MediaList", .name = "stylesheets : : MediaList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 118, .structural_status = .integrated },
        structural.Member{ .id = "CSSImportRule/attribute/styleSheet/1058f46cdf29cd257cadfbef", .name = "styleSheet", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"styleSheet\",\"static\":false,\"special\":[],\"type\":\"CSSStyleSheet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 119, .structural_status = .integrated },
        structural.Member{ .id = "CSSImportRule/attribute/supportsText/3b0301e4d0b964f0e8c61ffb", .name = "supportsText", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"supportsText\",\"static\":false,\"special\":[],\"type\":\"CSSOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 103, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/CSSImportRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
