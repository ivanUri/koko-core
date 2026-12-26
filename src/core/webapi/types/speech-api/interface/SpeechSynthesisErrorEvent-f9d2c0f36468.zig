// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:221
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SpeechSynthesisErrorEvent",
    .name = "SpeechSynthesisErrorEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 221,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "SpeechSynthesisEvent",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "SpeechSynthesisErrorEvent/attribute/error/6981e73d8dbc424f29ce80fc", .name = "error", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"SpeechSynthesisErrorCode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SpeechSynthesisErrorCode", .kind = .@"enum", .native_kind = .@"enum", .idl = "SpeechSynthesisErrorCode", .name = "SpeechSynthesisErrorCode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 223, .structural_status = .integrated }, structural.Member{ .id = "SpeechSynthesisErrorEvent/constructor/constructor/6b9593ffbe612591d6ce3dfe", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SpeechSynthesisErrorEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/SpeechSynthesisErrorEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "SpeechSynthesisErrorEventInit", .name = "SpeechSynthesisErrorEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "speech-api.idl", .source_line = 222, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
