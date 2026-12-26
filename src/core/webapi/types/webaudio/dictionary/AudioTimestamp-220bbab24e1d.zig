// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:115
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioTimestamp",
    .name = "AudioTimestamp",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 115,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/AudioTimestamp/dictionary-member/contextTime/ae7171bfc24f70797212df90", .name = "contextTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"contextTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 116, .structural_status = .integrated },
        .{ .id = "dictionary/AudioTimestamp/dictionary-member/performanceTime/3c6fe32dd29252ac80867c97", .name = "performanceTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"performanceTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 117, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
