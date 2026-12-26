// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:126
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/KeyframeEffectOptions",
    .name = "KeyframeEffectOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 126,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EffectTiming",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/KeyframeEffectOptions/dictionary-member/composite/02d67d7b1d668ce9389df507", .name = "composite", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"composite\",\"static\":false,\"special\":[],\"type\":\"CompositeOperation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CompositeOperation", .kind = .enum, .native_kind = .enum, .idl = "CompositeOperation", .name = "CompositeOperation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"replace\"", .source_file = "web-animations.idl", .source_line = 127, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyframeEffectOptions/dictionary-member/iterationComposite/de7111e9b8e2b1acd8cce548", .name = "iterationComposite", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"iterationComposite\",\"static\":false,\"special\":[],\"type\":\"IterationCompositeOperation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/IterationCompositeOperation", .kind = .enum, .native_kind = .enum, .idl = "IterationCompositeOperation", .name = "IterationCompositeOperation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"replace\"", .source_file = "web-animations-2.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/KeyframeEffectOptions/dictionary-member/pseudoElement/09770a3b1613c4090d688bd7", .name = "pseudoElement", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pseudoElement\",\"static\":false,\"special\":[],\"type\":\"CSSOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "web-animations.idl", .source_line = 128, .structural_status = .integrated }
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
