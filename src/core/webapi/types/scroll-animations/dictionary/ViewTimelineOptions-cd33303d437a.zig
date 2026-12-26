// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scroll-animations.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ViewTimelineOptions",
    .name = "ViewTimelineOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "scroll-animations.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ViewTimelineOptions/dictionary-member/axis/da1367a649413de0cc6ed3f9", .name = "axis", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"axis\",\"static\":false,\"special\":[],\"type\":\"ScrollAxis\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ScrollAxis", .kind = .enum, .native_kind = .enum, .idl = "ScrollAxis", .name = "ScrollAxis", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"block\"", .source_file = "scroll-animations.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ViewTimelineOptions/dictionary-member/subject/2d986db1d913772edbcf80ce", .name = "subject", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"subject\",\"static\":false,\"special\":[],\"type\":\"Element\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scroll-animations.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ViewTimelineOptions/operation/anonymous/657d0c435700c10594e80403", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=\",\"returnType\":\"(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=\",\"arguments\":[{\"type\":\"DOMString or sequence<(CSSNumericValue or CSSKeywordValue)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=", .kind = .external, .native_kind = .reference, .idl = "(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=", .name = "(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=", .nullable = false }, .return_type = .{ .id = "external/(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=", .kind = .external, .native_kind = .reference, .idl = "(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=", .name = "(DOMString or sequence<(CSSNumericValue or CSSKeywordValue)>)inset=", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/DOMString or sequence<(CSSNumericValue or CSSKeywordValue)", .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<(CSSNumericValue or CSSKeywordValue)", .name = "DOMString or sequence<(CSSNumericValue or CSSKeywordValue)", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "scroll-animations.idl", .source_line = 28, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
