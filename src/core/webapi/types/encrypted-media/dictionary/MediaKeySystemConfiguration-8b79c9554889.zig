// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaKeySystemConfiguration",
    .name = "MediaKeySystemConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 19,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/audioCapabilities/60e9583e218a6fa0b0ab56a7", .name = "audioCapabilities", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audioCapabilities\",\"static\":false,\"special\":[],\"type\":\"sequence<MediaKeySystemMediaCapability>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaKeySystemMediaCapability", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaKeySystemMediaCapability", .name = "MediaKeySystemMediaCapability", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "encrypted-media.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/distinctiveIdentifier/8c4bb79ef4fc7a4d81cf7d76", .name = "distinctiveIdentifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"distinctiveIdentifier\",\"static\":false,\"special\":[],\"type\":\"MediaKeysRequirement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaKeysRequirement", .kind = .enum, .native_kind = .enum, .idl = "MediaKeysRequirement", .name = "MediaKeysRequirement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"optional\"", .source_file = "encrypted-media.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/initDataTypes/8e33fadf4753d45d2f56ccc7", .name = "initDataTypes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initDataTypes\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "encrypted-media.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/label/ec85d14b68facc9a28c040f2", .name = "label", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "encrypted-media.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/persistentState/2bed2424d23d25bf7838e8a4", .name = "persistentState", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"persistentState\",\"static\":false,\"special\":[],\"type\":\"MediaKeysRequirement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaKeysRequirement", .kind = .enum, .native_kind = .enum, .idl = "MediaKeysRequirement", .name = "MediaKeysRequirement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"optional\"", .source_file = "encrypted-media.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/sessionTypes/aa527e34f8817f7a6b6b0688", .name = "sessionTypes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sessionTypes\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemConfiguration/dictionary-member/videoCapabilities/5cf2eac76da0de76f2969d57", .name = "videoCapabilities", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"videoCapabilities\",\"static\":false,\"special\":[],\"type\":\"sequence<MediaKeySystemMediaCapability>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaKeySystemMediaCapability", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaKeySystemMediaCapability", .name = "MediaKeySystemMediaCapability", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "encrypted-media.idl", .source_line = 23, .structural_status = .integrated }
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
