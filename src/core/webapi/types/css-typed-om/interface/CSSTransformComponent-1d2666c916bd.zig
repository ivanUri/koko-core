// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:276
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSTransformComponent",
    .name = "CSSTransformComponent",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 276,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSTransformComponent/attribute/is2D/87d85764926ff21d1918444d", .name = "is2D", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"is2D\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 278, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformComponent/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 277, .structural_status = .integrated },
        structural.Member{ .id = "CSSTransformComponent/operation/toMatrix/e9de16f7d5d79e4ee4bbea9d", .name = "toMatrix", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toMatrix\",\"static\":false,\"special\":[],\"type\":\"DOMMatrix\",\"returnType\":\"DOMMatrix\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMMatrix", .kind = .interface, .native_kind = .reference, .idl = "DOMMatrix", .name = "DOMMatrix", .nullable = false }, .return_type = .{ .id = "webref/interface/DOMMatrix", .kind = .interface, .native_kind = .reference, .idl = "DOMMatrix", .name = "DOMMatrix", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 279, .structural_status = .integrated }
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
