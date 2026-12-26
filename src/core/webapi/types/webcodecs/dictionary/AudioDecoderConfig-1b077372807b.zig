// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:140
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioDecoderConfig",
    .name = "AudioDecoderConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 140,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioDecoderConfig/dictionary-member/codec/06e6d1e4516159cb6171dae9", .name = "codec", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"codec\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 141, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDecoderConfig/dictionary-member/description/180fea70779a507e842e6848", .name = "description", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"AllowSharedBufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/AllowSharedBufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "AllowSharedBufferSource", .name = "AllowSharedBufferSource", .nullable = false, .target = &.{ .id = "union/98c298e75d2f0163d06c13d6", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 144, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDecoderConfig/dictionary-member/numberOfChannels/909e5dfb3aceb23ea6300159", .name = "numberOfChannels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfChannels\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 143, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDecoderConfig/dictionary-member/sampleRate/71515b9d4996434b71ec2db6", .name = "sampleRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleRate\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 142, .structural_status = .integrated }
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
