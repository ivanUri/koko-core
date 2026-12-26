// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/StylePropertyMapReadOnly",
    .name = "StylePropertyMapReadOnly",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 14,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "StylePropertyMapReadOnly/attribute/size/54b5406c4027ceb7c1acdec8", .name = "size", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "StylePropertyMapReadOnly/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"USVString,sequence<CSSStyleValue>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/USVString,sequence<CSSStyleValue>", .kind = .external, .native_kind = .reference, .idl = "USVString,sequence<CSSStyleValue>", .name = "USVString,sequence<CSSStyleValue>", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "StylePropertyMapReadOnly/operation/get/721e129e01156a2f9bffa06d", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"(undefined or CSSStyleValue)\",\"returnType\":\"(undefined or CSSStyleValue)\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/1445e7afeca3cd1560fa3b23", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .return_type = .{ .id = "union/d0629529cb650512b9ee9eb4", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .arguments = &.{ .{ .name = "property", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "StylePropertyMapReadOnly/operation/getAll/3eae9adadc9448cfd8cf6c9c", .name = "getAll", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAll\",\"static\":false,\"special\":[],\"type\":\"sequence<CSSStyleValue>\",\"returnType\":\"sequence<CSSStyleValue>\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .arguments = &.{ .{ .name = "property", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "StylePropertyMapReadOnly/operation/has/4cfd7f40111c4643e488a458", .name = "has", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"has\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "property", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 18, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/TypedOM.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
