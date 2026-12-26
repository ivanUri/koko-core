// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:420
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DynamicsCompressorOptions",
    .name = "DynamicsCompressorOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 420,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DynamicsCompressorOptions/dictionary-member/attack/763fbd2abcb0d0f151cf3825", .name = "attack", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attack\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.003", .source_file = "webaudio.idl", .source_line = 421, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DynamicsCompressorOptions/dictionary-member/knee/34cb300a6a95c87fbbe0757d", .name = "knee", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"knee\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "30", .source_file = "webaudio.idl", .source_line = 422, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DynamicsCompressorOptions/dictionary-member/ratio/dcd5c25473c4f77399a8a77a", .name = "ratio", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ratio\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "12", .source_file = "webaudio.idl", .source_line = 424, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DynamicsCompressorOptions/dictionary-member/release/6bb14c66f89e851222e0ced8", .name = "release", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"release\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.25", .source_file = "webaudio.idl", .source_line = 425, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DynamicsCompressorOptions/dictionary-member/threshold/6df2761af7050328b39650e9", .name = "threshold", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"threshold\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-24", .source_file = "webaudio.idl", .source_line = 426, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DynamicsCompressorOptions/operation/anonymous/d2db481deeb62e67d2b0dc38", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(float or MakeupGainOptions)makeupGain=\",\"returnType\":\"(float or MakeupGainOptions)makeupGain=\",\"arguments\":[{\"type\":\"float or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(float or MakeupGainOptions)makeupGain=", .kind = .external, .native_kind = .reference, .idl = "(float or MakeupGainOptions)makeupGain=", .name = "(float or MakeupGainOptions)makeupGain=", .nullable = false }, .return_type = .{ .id = "external/(float or MakeupGainOptions)makeupGain=", .kind = .external, .native_kind = .reference, .idl = "(float or MakeupGainOptions)makeupGain=", .name = "(float or MakeupGainOptions)makeupGain=", .nullable = false }, .arguments = &.{ .{ .name = "MakeupGainOptions", .type = .{ .id = "external/float or", .kind = .external, .native_kind = .reference, .idl = "float or", .name = "float or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 423, .structural_status = .integrated }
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
