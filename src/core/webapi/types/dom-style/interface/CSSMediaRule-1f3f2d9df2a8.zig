// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:92
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSMediaRule",
    .name = "CSSMediaRule",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 92,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSMediaRule/attribute/cssRules/f7a722bf5b8fa3cd5172aec7", .name = "cssRules", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cssRules\",\"static\":false,\"special\":[],\"type\":\"CSSRuleList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSRuleList", .kind = .interface, .native_kind = .reference, .idl = "CSSRuleList", .name = "CSSRuleList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "CSSMediaRule/attribute/matches/2900c7c2e82f73e60b0c23aa", .name = "matches", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matches\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "CSSMediaRule/attribute/media/5072922c0c7ecaa80cba59df", .name = "media", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"media\",\"static\":false,\"special\":[],\"type\":\"stylesheets : : MediaList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/stylesheets : : MediaList", .kind = .external, .native_kind = .reference, .idl = "stylesheets : : MediaList", .name = "stylesheets : : MediaList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 93, .structural_status = .integrated },
        structural.Member{ .id = "CSSMediaRule/operation/raises/302c6474e27ab299245c026d", .name = "raises", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"raises\",\"static\":false,\"special\":[],\"type\":\"unsigned long insertRule(in DOMString rule,in unsigned long index)\",\"returnType\":\"unsigned long insertRule(in DOMString rule,in unsigned long index)\",\"arguments\":[{\"type\":\"dom : :\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/unsigned long insertRule(in DOMString rule,in unsigned long index)", .kind = .external, .native_kind = .reference, .idl = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .name = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .nullable = false }, .return_type = .{ .id = "external/unsigned long insertRule(in DOMString rule,in unsigned long index)", .kind = .external, .native_kind = .reference, .idl = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .name = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .nullable = false }, .arguments = &.{ .{ .name = "DOMException", .type = .{ .id = "external/dom : :", .kind = .external, .native_kind = .reference, .idl = "dom : :", .name = "dom : :", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 761, .structural_status = .integrated },
        structural.Member{ .id = "CSSMediaRule/operation/raises/30d36a2c867f6cdeeb8f4728", .name = "raises", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"raises\",\"static\":false,\"special\":[],\"type\":\"unsigned long insertRule(in DOMString rule,in unsigned long index)\",\"returnType\":\"unsigned long insertRule(in DOMString rule,in unsigned long index)\",\"arguments\":[{\"type\":\"\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/unsigned long insertRule(in DOMString rule,in unsigned long index)", .kind = .external, .native_kind = .reference, .idl = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .name = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .nullable = false }, .return_type = .{ .id = "external/unsigned long insertRule(in DOMString rule,in unsigned long index)", .kind = .external, .native_kind = .reference, .idl = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .name = "unsigned long insertRule(in DOMString rule,in unsigned long index)", .nullable = false }, .arguments = &.{ .{ .name = "DOMException", .type = .{ .kind = .none }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 95, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/CSSMediaRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
