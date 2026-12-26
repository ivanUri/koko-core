// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/StyleSheetList",
    .name = "StyleSheetList",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "StyleSheetList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheetList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"CSSStyleSheet?\",\"returnType\":\"CSSStyleSheet?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = true }, .return_type = .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = true }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cssom.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheetList/operation/item/ff6ce79c0325fd1afeab90f5", .name = "item", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[],\"type\":\"StyleSheet\",\"returnType\":\"StyleSheet\",\"arguments\":[{\"type\":\"in unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StyleSheet", .kind = .interface, .native_kind = .reference, .idl = "StyleSheet", .name = "StyleSheet", .nullable = false }, .return_type = .{ .id = "webref/interface/StyleSheet", .kind = .interface, .native_kind = .reference, .idl = "StyleSheet", .name = "StyleSheet", .nullable = false }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "external/in unsigned long", .kind = .external, .native_kind = .reference, .idl = "in unsigned long", .name = "in unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/StyleSheetList.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
