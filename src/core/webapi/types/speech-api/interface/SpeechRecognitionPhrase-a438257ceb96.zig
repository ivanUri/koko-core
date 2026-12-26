// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:142
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SpeechRecognitionPhrase",
    .name = "SpeechRecognitionPhrase",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 142,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SpeechRecognitionPhrase/attribute/boost/ef3532753f6ec1abf12e06d7", .name = "boost", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"boost\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 145, .structural_status = .integrated },
        structural.Member{ .id = "SpeechRecognitionPhrase/attribute/phrase/2697018bc96c97f2804b99b6", .name = "phrase", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"phrase\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 144, .structural_status = .integrated },
        structural.Member{ .id = "SpeechRecognitionPhrase/constructor/constructor/0bfb5685694c10a257def842", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"float\",\"optional\":true,\"variadic\":false,\"default\":\"1.0\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "phrase", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "boost", .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .optional = true, .variadic = false, .default_value = "1.0", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "speech-api.idl", .source_line = 143, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
