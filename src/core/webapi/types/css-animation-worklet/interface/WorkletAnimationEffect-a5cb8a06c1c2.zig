// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-animation-worklet.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WorkletAnimationEffect",
    .name = "WorkletAnimationEffect",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-animation-worklet.idl",
    .source_line = 19,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "AnimationWorklet" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WorkletAnimationEffect/attribute/localTime/fbf6bd94c42586d79fa3289f", .name = "localTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"localTime\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "WorkletAnimationEffect/operation/getComputedTiming/73d572f8e3ecacafdc0e746d", .name = "getComputedTiming", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getComputedTiming\",\"static\":false,\"special\":[],\"type\":\"ComputedEffectTiming\",\"returnType\":\"ComputedEffectTiming\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/ComputedEffectTiming", .kind = .dictionary, .native_kind = .dictionary, .idl = "ComputedEffectTiming", .name = "ComputedEffectTiming", .nullable = false }, .return_type = .{ .id = "webref/dictionary/ComputedEffectTiming", .kind = .dictionary, .native_kind = .dictionary, .idl = "ComputedEffectTiming", .name = "ComputedEffectTiming", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "WorkletAnimationEffect/operation/getTiming/7faa510b0e6a51e4a6703b6f", .name = "getTiming", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTiming\",\"static\":false,\"special\":[],\"type\":\"EffectTiming\",\"returnType\":\"EffectTiming\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/EffectTiming", .kind = .dictionary, .native_kind = .dictionary, .idl = "EffectTiming", .name = "EffectTiming", .nullable = false }, .return_type = .{ .id = "webref/dictionary/EffectTiming", .kind = .dictionary, .native_kind = .dictionary, .idl = "EffectTiming", .name = "EffectTiming", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
