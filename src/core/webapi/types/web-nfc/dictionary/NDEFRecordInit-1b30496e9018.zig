// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-nfc.idl:31
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NDEFRecordInit",
    .name = "NDEFRecordInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-nfc.idl",
    .source_line = 31,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/NDEFRecordInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NDEFRecordInit/dictionary-member/encoding/4247146b06512b6dc3b876c0", .name = "encoding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"encoding\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NDEFRecordInit/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NDEFRecordInit/dictionary-member/lang/3258e08c00b66bf33ab09166", .name = "lang", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lang\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NDEFRecordInit/dictionary-member/mediaType/3ba0a33695332cca606ce05a", .name = "mediaType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mediaType\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NDEFRecordInit/dictionary-member/recordType/e6614c8b6ede3dfeac4affcb", .name = "recordType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"recordType\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 32, .structural_status = .integrated }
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
