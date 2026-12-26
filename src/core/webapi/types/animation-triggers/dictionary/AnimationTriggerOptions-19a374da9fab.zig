// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: animation-triggers.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AnimationTriggerOptions",
    .name = "AnimationTriggerOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "animation-triggers.idl",
    .source_line = 17,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AnimationTriggerOptions/dictionary-member/behavior/d867f7a743fbaefbd716ae83", .name = "behavior", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"behavior\",\"static\":false,\"special\":[],\"type\":\"AnimationTriggerBehavior?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/AnimationTriggerBehavior", .kind = .external, .native_kind = .reference, .idl = "AnimationTriggerBehavior", .name = "AnimationTriggerBehavior", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"once\"", .source_file = "animation-triggers.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AnimationTriggerOptions/dictionary-member/timeline/66fadc81b6d015a873c64982", .name = "timeline", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timeline\",\"static\":false,\"special\":[],\"type\":\"AnimationTimeline?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AnimationTimeline", .kind = .interface, .native_kind = .reference, .idl = "AnimationTimeline", .name = "AnimationTimeline", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AnimationTriggerOptions/operation/anonymous/af29e08e77b4b891656bf73d", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=\",\"returnType\":\"(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=\",\"arguments\":[{\"type\":\"TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=", .kind = .external, .native_kind = .reference, .idl = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=", .name = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=", .nullable = false }, .return_type = .{ .id = "external/(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=", .kind = .external, .native_kind = .reference, .idl = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=", .name = "(TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or DOMString)activationRangeStart=", .nullable = false }, .arguments = &.{ .{ .name = "DOMString", .type = .{ .id = "external/TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or", .kind = .external, .native_kind = .reference, .idl = "TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or", .name = "TimelineRangeOffset or CSSNumericValue or CSSKeywordValue or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 20, .structural_status = .integrated }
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
