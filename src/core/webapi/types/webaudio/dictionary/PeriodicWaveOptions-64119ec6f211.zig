// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:569
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PeriodicWaveOptions",
    .name = "PeriodicWaveOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 569,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "PeriodicWaveConstraints",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/PeriodicWaveOptions/dictionary-member/imag/83f998bfb5ff6cffdeae144f", .name = "imag", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"imag\",\"static\":false,\"special\":[],\"type\":\"sequence<float>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 571, .structural_status = .integrated },
        .{ .id = "dictionary/PeriodicWaveOptions/dictionary-member/real/3e7b440f72f67bdaa3775c3f", .name = "real", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"real\",\"static\":false,\"special\":[],\"type\":\"sequence<float>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 570, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
