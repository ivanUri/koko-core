// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encoding.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TextEncoder",
    .name = "TextEncoder",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "encoding.idl",
    .source_line = 39,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TextEncoder/attribute/encoding/d1e4110c52242e84a936d5ba", .name = "encoding", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"encoding\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "TextEncoder/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encoding.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "TextEncoder/operation/encode/9b3d7f642e7d75b0685616ea", .name = "encode", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"encode\",\"static\":false,\"special\":[],\"type\":\"Uint8Array\",\"returnType\":\"Uint8Array\",\"arguments\":[{\"type\":\"USVString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false }, .return_type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false }, .arguments = &.{ .{ .name = "input", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "encoding.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "TextEncoder/operation/encodeInto/1a4b8630944acbf5a0e8cc7d", .name = "encodeInto", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"encodeInto\",\"static\":false,\"special\":[],\"type\":\"TextEncoderEncodeIntoResult\",\"returnType\":\"TextEncoderEncodeIntoResult\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"Uint8Array\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[{\"name\":\"AllowShared\"}]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/TextEncoderEncodeIntoResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "TextEncoderEncodeIntoResult", .name = "TextEncoderEncodeIntoResult", .nullable = false }, .return_type = .{ .id = "webref/dictionary/TextEncoderEncodeIntoResult", .kind = .dictionary, .native_kind = .dictionary, .idl = "TextEncoderEncodeIntoResult", .name = "TextEncoderEncodeIntoResult", .nullable = false }, .arguments = &.{ .{ .name = "source", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "destination", .type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[{\"name\":\"AllowShared\"}]" } }, .default_value = "", .source_file = "encoding.idl", .source_line = 43, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/encoding/TextEncoder.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
