// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-properties-values-api.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PropertyDefinition",
    .name = "PropertyDefinition",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-properties-values-api.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PropertyDefinition/dictionary-member/inherits/60b6f047d645c61c5f08a2c0", .name = "inherits", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inherits\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "css-properties-values-api.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PropertyDefinition/dictionary-member/initialValue/d021b15ce8647f2989bf2cf4", .name = "initialValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initialValue\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-properties-values-api.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PropertyDefinition/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-properties-values-api.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PropertyDefinition/dictionary-member/syntax/d74ab410af3c1d336c7ad633", .name = "syntax", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"syntax\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"*\"", .source_file = "css-properties-values-api.idl", .source_line = 8, .structural_status = .integrated }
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
