// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:36
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/InputEventInit",
    .name = "InputEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 36,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "UIEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/InputEventInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "uievents.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/InputEventInit/dictionary-member/dataTransfer/4ce9453e4dd7b2c21c8f09a2", .name = "dataTransfer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataTransfer\",\"static\":false,\"special\":[],\"type\":\"DataTransfer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DataTransfer", .kind = .interface, .native_kind = .reference, .idl = "DataTransfer", .name = "DataTransfer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "input-events.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/InputEventInit/dictionary-member/inputType/7a0bbb5948e39d0dfa44735b", .name = "inputType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "uievents.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/InputEventInit/dictionary-member/isComposing/acd7ead2c39d2e6c26933cdd", .name = "isComposing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"isComposing\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "uievents.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/InputEventInit/dictionary-member/targetRanges/e916b6e5c7871e2865c93cfd", .name = "targetRanges", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"targetRanges\",\"static\":false,\"special\":[],\"type\":\"sequence<StaticRange>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/StaticRange", .kind = .interface, .native_kind = .reference, .idl = "StaticRange", .name = "StaticRange", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "input-events.idl", .source_line = 13, .structural_status = .integrated }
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
