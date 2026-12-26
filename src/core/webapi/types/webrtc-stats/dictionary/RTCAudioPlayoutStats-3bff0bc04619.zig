// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:194
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCAudioPlayoutStats",
    .name = "RTCAudioPlayoutStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 194,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCAudioPlayoutStats/dictionary-member/kind/574c87151ab7ac8153cbc6d8", .name = "kind", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"kind\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 195, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioPlayoutStats/dictionary-member/synthesizedSamplesDuration/81a0cf67a3aa1ee4c95dd73f", .name = "synthesizedSamplesDuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"synthesizedSamplesDuration\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 196, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioPlayoutStats/dictionary-member/synthesizedSamplesEvents/f8ebcaf8df0635423125fe27", .name = "synthesizedSamplesEvents", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"synthesizedSamplesEvents\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 197, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioPlayoutStats/dictionary-member/totalPlayoutDelay/c24783e568726249fbc2ac95", .name = "totalPlayoutDelay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"totalPlayoutDelay\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 199, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioPlayoutStats/dictionary-member/totalSamplesCount/a8d01e1f65f7f57b960e4c01", .name = "totalSamplesCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"totalSamplesCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 200, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioPlayoutStats/dictionary-member/totalSamplesDuration/3e0743343c619303455c304c", .name = "totalSamplesDuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"totalSamplesDuration\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 198, .structural_status = .integrated }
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
