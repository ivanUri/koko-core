// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encoding.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TextDecoder",
    .name = "TextDecoder",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "encoding.idl",
    .source_line = 22,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "TextDecoder/attribute/encoding/d1e4110c52242e84a936d5ba", .name = "encoding", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"encoding\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 7, .structural_status = .integrated },
        .{ .id = "TextDecoder/attribute/fatal/21efe1a36f328718e39f398f", .name = "fatal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fatal\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 8, .structural_status = .integrated },
        .{ .id = "TextDecoder/attribute/ignoreBOM/98bb5163594dea308d135a7a", .name = "ignoreBOM", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ignoreBOM\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 9, .structural_status = .integrated },
        .{ .id = "TextDecoder/constructor/constructor/af199e04c59d8278e50bfe4a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"utf-8\\\"\",\"extendedAttributes\":[]},{\"type\":\"TextDecoderOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "label", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"utf-8\"", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "TextDecoderOptions", .name = "TextDecoderOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "encoding.idl", .source_line = 23, .structural_status = .integrated },
        .{ .id = "TextDecoder/operation/decode/1236e7da5d128f213ac3d114", .name = "decode", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"decode\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":\"USVString\",\"arguments\":[{\"type\":\"AllowSharedBufferSource\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TextDecodeOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .arguments = &.{ .{ .name = "input", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "AllowSharedBufferSource", .name = "AllowSharedBufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "TextDecodeOptions", .name = "TextDecodeOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "encoding.idl", .source_line = 25, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/encoding/TextDecoder.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
