// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:188
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SpeechSynthesisEvent",
    .name = "SpeechSynthesisEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 188,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SpeechSynthesisEvent/attribute/charIndex/c48f8971ab288be8755a12cd", .name = "charIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"charIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 191, .structural_status = .integrated },
        structural.Member{ .id = "SpeechSynthesisEvent/attribute/charLength/ebd7b8b40a882e293daf91a7", .name = "charLength", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"charLength\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "SpeechSynthesisEvent/attribute/elapsedTime/f5ebba6bd9105319cbd6ae53", .name = "elapsedTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"elapsedTime\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 193, .structural_status = .integrated },
        structural.Member{ .id = "SpeechSynthesisEvent/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 194, .structural_status = .integrated },
        structural.Member{ .id = "SpeechSynthesisEvent/attribute/utterance/f6b6ad29b4746b707dd435da", .name = "utterance", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"utterance\",\"static\":false,\"special\":[],\"type\":\"SpeechSynthesisUtterance\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SpeechSynthesisUtterance", .kind = .interface, .native_kind = .reference, .idl = "SpeechSynthesisUtterance", .name = "SpeechSynthesisUtterance", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 190, .structural_status = .integrated },
        structural.Member{ .id = "SpeechSynthesisEvent/constructor/constructor/8f3aa1a353f36615429ef83a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SpeechSynthesisEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/SpeechSynthesisEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "SpeechSynthesisEventInit", .name = "SpeechSynthesisEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "speech-api.idl", .source_line = 189, .structural_status = .integrated }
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
