// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:255
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AnalyserOptions",
    .name = "AnalyserOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 255,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AnalyserOptions/dictionary-member/fftSize/ca9e607cbfe1a550854d72ea", .name = "fftSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fftSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "2048", .source_file = "webaudio.idl", .source_line = 256, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AnalyserOptions/dictionary-member/maxDecibels/bced541ec5667bf872b1f5e4", .name = "maxDecibels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxDecibels\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-30", .source_file = "webaudio.idl", .source_line = 257, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AnalyserOptions/dictionary-member/minDecibels/d2bfb4eaf7b35c7093e3b946", .name = "minDecibels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"minDecibels\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-100", .source_file = "webaudio.idl", .source_line = 258, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AnalyserOptions/dictionary-member/smoothingTimeConstant/35369e58aed97285e07bdf85", .name = "smoothingTimeConstant", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"smoothingTimeConstant\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.8", .source_file = "webaudio.idl", .source_line = 259, .structural_status = .integrated }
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
