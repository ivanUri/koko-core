// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:71
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaCapabilitiesKeySystemConfiguration",
    .name = "MediaCapabilitiesKeySystemConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 71,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/audio/0964ababc1810f0bdab6ec5f", .name = "audio", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audio\",\"static\":false,\"special\":[],\"type\":\"KeySystemTrackConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/KeySystemTrackConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "KeySystemTrackConfiguration", .name = "KeySystemTrackConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/distinctiveIdentifier/8c4bb79ef4fc7a4d81cf7d76", .name = "distinctiveIdentifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"distinctiveIdentifier\",\"static\":false,\"special\":[],\"type\":\"MediaKeysRequirement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaKeysRequirement", .kind = .enum, .native_kind = .enum, .idl = "MediaKeysRequirement", .name = "MediaKeysRequirement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"optional\"", .source_file = "media-capabilities.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/initDataType/41f33d72c7b975ee5ed97413", .name = "initDataType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initDataType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "media-capabilities.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/keySystem/011eefb8224213077a470cbf", .name = "keySystem", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keySystem\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/persistentState/2bed2424d23d25bf7838e8a4", .name = "persistentState", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"persistentState\",\"static\":false,\"special\":[],\"type\":\"MediaKeysRequirement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaKeysRequirement", .kind = .enum, .native_kind = .enum, .idl = "MediaKeysRequirement", .name = "MediaKeysRequirement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"optional\"", .source_file = "media-capabilities.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/sessionTypes/aa527e34f8817f7a6b6b0688", .name = "sessionTypes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sessionTypes\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesKeySystemConfiguration/dictionary-member/video/4f6fa71b7c6d3c05a4cbc81a", .name = "video", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"video\",\"static\":false,\"special\":[],\"type\":\"KeySystemTrackConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/KeySystemTrackConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "KeySystemTrackConfiguration", .name = "KeySystemTrackConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 78, .structural_status = .integrated }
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
