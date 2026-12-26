// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:337
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSMatrixComponent",
    .name = "CSSMatrixComponent",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 337,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSTransformComponent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSMatrixComponent/attribute/matrix/0559ff79ad40374ee7e70d95", .name = "matrix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matrix\",\"static\":false,\"special\":[],\"type\":\"DOMMatrix\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMMatrix", .kind = .interface, .native_kind = .reference, .idl = "DOMMatrix", .name = "DOMMatrix", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 339, .structural_status = .integrated },
        structural.Member{ .id = "CSSMatrixComponent/constructor/constructor/86944e492a2f67b850186490", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMMatrixReadOnly\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSMatrixComponentOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "matrix", .type = .{ .id = "webref/interface/DOMMatrixReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMMatrixReadOnly", .name = "DOMMatrixReadOnly", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/CSSMatrixComponentOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "CSSMatrixComponentOptions", .name = "CSSMatrixComponentOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 338, .structural_status = .integrated }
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
