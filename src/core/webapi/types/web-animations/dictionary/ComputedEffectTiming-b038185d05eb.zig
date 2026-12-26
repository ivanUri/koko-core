// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:86
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ComputedEffectTiming",
    .name = "ComputedEffectTiming",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 86,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EffectTiming",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ComputedEffectTiming/dictionary-member/activeDuration/afa3fef7b8994235121606c2", .name = "activeDuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"activeDuration\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ComputedEffectTiming/dictionary-member/currentIteration/54bbea0e6d658e65c8313302", .name = "currentIteration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"currentIteration\",\"static\":false,\"special\":[],\"type\":\"unrestricted double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ComputedEffectTiming/dictionary-member/endTime/b520a07d6a498f85c8280381", .name = "endTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"endTime\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ComputedEffectTiming/dictionary-member/localTime/e0d356c568cb8e468f24b177", .name = "localTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"localTime\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = true, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ComputedEffectTiming/dictionary-member/progress/a55cba8283b05c2b3a272716", .name = "progress", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"progress\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ComputedEffectTiming/dictionary-member/startTime/a5347637af2cf9d13286d309", .name = "startTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"startTime\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 48, .structural_status = .integrated }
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
