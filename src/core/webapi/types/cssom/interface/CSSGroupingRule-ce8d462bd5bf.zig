// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom.idl:107
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSGroupingRule",
    .name = "CSSGroupingRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "cssom.idl",
    .source_line = 107,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSGroupingRule/attribute/cssRules/f7a722bf5b8fa3cd5172aec7", .name = "cssRules", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cssRules\",\"static\":false,\"special\":[],\"type\":\"CSSRuleList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSRuleList", .kind = .interface, .native_kind = .reference, .idl = "CSSRuleList", .name = "CSSRuleList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 108, .structural_status = .integrated },
        structural.Member{ .id = "CSSGroupingRule/operation/deleteRule/dcf7795408a4ed68e3309435", .name = "deleteRule", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"deleteRule\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cssom.idl", .source_line = 110, .structural_status = .integrated },
        structural.Member{ .id = "CSSGroupingRule/operation/insertRule/f3cf552e25023569d7489d21", .name = "insertRule", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"insertRule\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":\"unsigned long\",\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned long\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .arguments = &.{ .{ .name = "rule", .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cssom.idl", .source_line = 109, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/CSSGroupingRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
