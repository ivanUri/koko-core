// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:504
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/OscillatorOptions",
    .name = "OscillatorOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 504,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/OscillatorOptions/dictionary-member/detune/493353127162c123ccc05f99", .name = "detune", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"detune\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 507, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OscillatorOptions/dictionary-member/frequency/4a51e7a7162031a2c59c3718", .name = "frequency", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frequency\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "440", .source_file = "webaudio.idl", .source_line = 506, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OscillatorOptions/dictionary-member/periodicWave/720ed65656195fe73e7b8d3c", .name = "periodicWave", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"periodicWave\",\"static\":false,\"special\":[],\"type\":\"PeriodicWave\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PeriodicWave", .kind = .interface, .native_kind = .reference, .idl = "PeriodicWave", .name = "PeriodicWave", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 508, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OscillatorOptions/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"OscillatorType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/OscillatorType", .kind = .enum, .native_kind = .enum, .idl = "OscillatorType", .name = "OscillatorType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"sine\"", .source_file = "webaudio.idl", .source_line = 505, .structural_status = .integrated }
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
