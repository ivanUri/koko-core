// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaKeySystemMediaCapability",
    .name = "MediaKeySystemMediaCapability",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 29,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaKeySystemMediaCapability/dictionary-member/contentType/9caa5e14b93476483755bfeb", .name = "contentType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"contentType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "encrypted-media.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemMediaCapability/dictionary-member/encryptionScheme/26ad207459f908b8831ce08e", .name = "encryptionScheme", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"encryptionScheme\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "encrypted-media.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaKeySystemMediaCapability/dictionary-member/robustness/091ffb32719a1aa076eb1599", .name = "robustness", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"robustness\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "encrypted-media.idl", .source_line = 32, .structural_status = .integrated }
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
