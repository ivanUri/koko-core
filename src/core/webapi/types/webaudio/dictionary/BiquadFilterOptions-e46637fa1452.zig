// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:344
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BiquadFilterOptions",
    .name = "BiquadFilterOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 344,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BiquadFilterOptions/dictionary-member/detune/493353127162c123ccc05f99", .name = "detune", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"detune\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 347, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BiquadFilterOptions/dictionary-member/frequency/4a51e7a7162031a2c59c3718", .name = "frequency", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frequency\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "350", .source_file = "webaudio.idl", .source_line = 348, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BiquadFilterOptions/dictionary-member/gain/8b01df6dca91d0d50d1e0334", .name = "gain", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"gain\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 349, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BiquadFilterOptions/dictionary-member/Q/8a2d5d052609d81c69556d78", .name = "Q", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"Q\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webaudio.idl", .source_line = 346, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BiquadFilterOptions/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"BiquadFilterType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/BiquadFilterType", .kind = .enum, .native_kind = .enum, .idl = "BiquadFilterType", .name = "BiquadFilterType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"lowpass\"", .source_file = "webaudio.idl", .source_line = 345, .structural_status = .integrated }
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
