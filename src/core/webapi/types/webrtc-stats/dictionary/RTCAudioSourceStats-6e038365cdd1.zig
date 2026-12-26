// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:179
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCAudioSourceStats",
    .name = "RTCAudioSourceStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 179,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCMediaSourceStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCAudioSourceStats/dictionary-member/audioLevel/fac996776d19a386d17077bb", .name = "audioLevel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audioLevel\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 180, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioSourceStats/dictionary-member/echoReturnLoss/d839e04434353908e0786e6b", .name = "echoReturnLoss", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"echoReturnLoss\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 183, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioSourceStats/dictionary-member/echoReturnLossEnhancement/47e79e6c8a3324e7ae8871c5", .name = "echoReturnLossEnhancement", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"echoReturnLossEnhancement\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 184, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioSourceStats/dictionary-member/totalAudioEnergy/a488f0355678657833bf55c9", .name = "totalAudioEnergy", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"totalAudioEnergy\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 181, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCAudioSourceStats/dictionary-member/totalSamplesDuration/3e0743343c619303455c304c", .name = "totalSamplesDuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"totalSamplesDuration\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 182, .structural_status = .integrated }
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
