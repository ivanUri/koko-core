// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:141
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/KeyframeAnimationOptions",
    .name = "KeyframeAnimationOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 141,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "KeyframeEffectOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/KeyframeAnimationOptions/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "web-animations.idl", .source_line = 142, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyframeAnimationOptions/dictionary-member/timeline/66fadc81b6d015a873c64982", .name = "timeline", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timeline\",\"static\":false,\"special\":[],\"type\":\"AnimationTimeline?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AnimationTimeline", .kind = .interface, .native_kind = .reference, .idl = "AnimationTimeline", .name = "AnimationTimeline", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations.idl", .source_line = 143, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyframeAnimationOptions/dictionary-member/trigger/da9a998e90fc4b6af1d7d9a1", .name = "trigger", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"trigger\",\"static\":false,\"special\":[],\"type\":\"AnimationTrigger?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AnimationTrigger", .kind = .interface, .native_kind = .reference, .idl = "AnimationTrigger", .name = "AnimationTrigger", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 106, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyframeAnimationOptions/operation/anonymous/af29e08e77b4b891656bf73d", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=\",\"returnType\":\"(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=\",\"arguments\":[{\"type\":\"TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=", .kind = .external, .native_kind = .reference, .idl = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=", .name = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=", .nullable = false }, .return_type = .{ .id = "external/(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=", .kind = .external, .native_kind = .reference, .idl = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=", .name = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)rangeStart=", .nullable = false }, .arguments = &.{ .{ .name = "DOMString", .type = .{ .id = "external/TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or", .kind = .external, .native_kind = .reference, .idl = "TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or", .name = "TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 104, .structural_status = .integrated }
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
