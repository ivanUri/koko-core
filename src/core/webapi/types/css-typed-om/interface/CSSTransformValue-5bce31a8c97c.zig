// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:262
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSTransformValue",
    .name = "CSSTransformValue",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 262,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSStyleValue",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSTransformValue/attribute/is2D/87d85764926ff21d1918444d", .name = "is2D", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"is2D\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 269, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformValue/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 265, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformValue/constructor/constructor/6b78784fe3d5b6d670665de3", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"sequence<CSSTransformComponent>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "transforms", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSTransformComponent", .kind = .interface, .native_kind = .reference, .idl = "CSSTransformComponent", .name = "CSSTransformComponent", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 263, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformValue/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"CSSTransformComponent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSTransformComponent", .kind = .interface, .native_kind = .reference, .idl = "CSSTransformComponent", .name = "CSSTransformComponent", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 264, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformValue/operation/CSSTransformComponent/8878f14466dc24997adf500f", .name = "CSSTransformComponent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"CSSTransformComponent\",\"static\":false,\"special\":[\"getter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 266, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformValue/operation/toMatrix/e9de16f7d5d79e4ee4bbea9d", .name = "toMatrix", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toMatrix\",\"static\":false,\"special\":[],\"type\":\"DOMMatrix\",\"returnType\":\"DOMMatrix\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMMatrix", .kind = .interface, .native_kind = .reference, .idl = "DOMMatrix", .name = "DOMMatrix", .nullable = false }, .return_type = .{ .id = "webref/interface/DOMMatrix", .kind = .interface, .native_kind = .reference, .idl = "DOMMatrix", .name = "DOMMatrix", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 270, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformValue/operation/undefined/eb2eb802904d03af0c0b57f3", .name = "undefined", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"undefined\",\"static\":false,\"special\":[\"setter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSTransformComponent\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "val", .type = .{ .id = "webref/interface/CSSTransformComponent", .kind = .interface, .native_kind = .reference, .idl = "CSSTransformComponent", .name = "CSSTransformComponent", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 267, .structural_status = .integrated }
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
