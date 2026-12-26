// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:50
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HandwritingHints",
    .name = "HandwritingHints",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 50,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HandwritingHints/dictionary-member/alternatives/cab590c816d9593985d2c15b", .name = "alternatives", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alternatives\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "3", .source_file = "handwriting-recognition.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingHints/dictionary-member/inputType/7a0bbb5948e39d0dfa44735b", .name = "inputType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"mouse\"", .source_file = "handwriting-recognition.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingHints/dictionary-member/recognitionType/15e4008c5050408b5addd00f", .name = "recognitionType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"recognitionType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"text\"", .source_file = "handwriting-recognition.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingHints/dictionary-member/textContext/0778375d78c77134b82769bc", .name = "textContext", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"textContext\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 53, .structural_status = .integrated }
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
