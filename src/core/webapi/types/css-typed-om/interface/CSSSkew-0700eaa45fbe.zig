// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:309
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSSkew",
    .name = "CSSSkew",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 309,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSTransformComponent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSSkew/attribute/ax/3cba23a7689e18ab6723adbf", .name = "ax", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ax\",\"static\":false,\"special\":[],\"type\":\"CSSNumericValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 311, .structural_status = .integrated },
        structural.Member{ .id = "CSSSkew/attribute/ay/1a343028f6180b8345c325df", .name = "ay", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ay\",\"static\":false,\"special\":[],\"type\":\"CSSNumericValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 312, .structural_status = .integrated },
        structural.Member{ .id = "CSSSkew/constructor/constructor/1ecc6fb9dd91b1c41dc97946", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSNumericValue\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSNumericValue\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "ax", .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "ay", .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 310, .structural_status = .integrated }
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
