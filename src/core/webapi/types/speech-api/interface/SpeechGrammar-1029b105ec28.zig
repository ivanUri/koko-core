// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:123
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SpeechGrammar",
    .name = "SpeechGrammar",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 123,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SpeechGrammar/attribute/src/406391fb7a432292493d8d46", .name = "src", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"src\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 124, .structural_status = .integrated },
        structural.Member{ .id = "SpeechGrammar/attribute/weight/5f031bca6374e6821c975042", .name = "weight", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"weight\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 125, .structural_status = .integrated }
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
