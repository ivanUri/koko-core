// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:603
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WaveShaperOptions",
    .name = "WaveShaperOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 603,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WaveShaperOptions/dictionary-member/curve/38c5b1bb42cf22fc9428d369", .name = "curve", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"curve\",\"static\":false,\"special\":[],\"type\":\"sequence<float>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 604, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WaveShaperOptions/dictionary-member/oversample/5b168af037b80979c779e7f3", .name = "oversample", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"oversample\",\"static\":false,\"special\":[],\"type\":\"OverSampleType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/OverSampleType", .kind = .enum, .native_kind = .enum, .idl = "OverSampleType", .name = "OverSampleType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "webaudio.idl", .source_line = 605, .structural_status = .integrated }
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
