// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: scroll-animations.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ViewTimeline",
    .name = "ViewTimeline",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "scroll-animations.idl",
    .source_line = 32,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "ScrollTimeline",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ViewTimeline/attribute/endOffset/dd889fba21b4c791906755a0", .name = "endOffset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"endOffset\",\"static\":false,\"special\":[],\"type\":\"CSSNumericValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scroll-animations.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "ViewTimeline/attribute/startOffset/e88e9b76f04705dd52875a17", .name = "startOffset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startOffset\",\"static\":false,\"special\":[],\"type\":\"CSSNumericValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSNumericValue", .kind = .interface, .native_kind = .reference, .idl = "CSSNumericValue", .name = "CSSNumericValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scroll-animations.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "ViewTimeline/attribute/subject/10e80a9bcabff737fe3b1b8d", .name = "subject", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"subject\",\"static\":false,\"special\":[],\"type\":\"Element\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "scroll-animations.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "ViewTimeline/constructor/constructor/787ee46765a158f40dfeca7a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"ViewTimelineOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/ViewTimelineOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "ViewTimelineOptions", .name = "ViewTimelineOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "scroll-animations.idl", .source_line = 33, .structural_status = .integrated }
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
