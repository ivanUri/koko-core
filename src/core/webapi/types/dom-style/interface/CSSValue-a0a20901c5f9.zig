// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:153
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSValue",
    .name = "CSSValue",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 153,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSValue/attribute/cssText/9ca5b4502ab2c10e2c1cc195", .name = "cssText", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cssText\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 161, .structural_status = .integrated },
        structural.Member{ .id = "CSSValue/attribute/cssValueType/39dcb673a76b5cbe47abb864", .name = "cssValueType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cssValueType\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 164, .structural_status = .integrated },
        structural.Member{ .id = "CSSValue/constant/CSS_CUSTOM/75a907cd7830d25a664eb39c", .name = "CSS_CUSTOM", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"CSS_CUSTOM\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 159, .structural_status = .integrated },
        structural.Member{ .id = "CSSValue/constant/CSS_INHERIT/79309fc449a4b2deead64c1d", .name = "CSS_INHERIT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"CSS_INHERIT\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 156, .structural_status = .integrated },
        structural.Member{ .id = "CSSValue/constant/CSS_PRIMITIVE_VALUE/1f14210e8834e6ef8012e961", .name = "CSS_PRIMITIVE_VALUE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"CSS_PRIMITIVE_VALUE\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 157, .structural_status = .integrated },
        structural.Member{ .id = "CSSValue/constant/CSS_VALUE_LIST/e8fec9336214cc9ffbddaaf3", .name = "CSS_VALUE_LIST", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"CSS_VALUE_LIST\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 158, .structural_status = .integrated }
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
