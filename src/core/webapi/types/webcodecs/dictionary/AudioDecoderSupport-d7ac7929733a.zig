// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:120
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioDecoderSupport",
    .name = "AudioDecoderSupport",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 120,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioDecoderSupport/dictionary-member/config/2de3bf9ef6cea971aa10e90d", .name = "config", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"config\",\"static\":false,\"special\":[],\"type\":\"AudioDecoderConfig\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AudioDecoderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "AudioDecoderConfig", .name = "AudioDecoderConfig", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 122, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDecoderSupport/dictionary-member/supported/5bf90e231bc2b91f69144100", .name = "supported", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"supported\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 121, .structural_status = .integrated }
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
