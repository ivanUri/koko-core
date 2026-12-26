// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:316
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSSkewX",
    .name = "CSSSkewX",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 316,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSTransformComponent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSSkewX/attribute/ax/3cba23a7689e18ab6723adbf", .name = "ax", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ax\",\"static\":false,\"special\":[],\"type\":\"CSSNumericValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 318, .structural_status = .integrated },
        structural.Member{ .id = "CSSSkewX/constructor/constructor/e5d2c4369b4644e8c0fea5b0", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSNumericValue\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "ax", .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 317, .structural_status = .integrated }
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
