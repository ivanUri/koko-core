// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:502
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ImageDecoderInit",
    .name = "ImageDecoderInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 502,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/colorSpaceConversion/fc3097b9ae8405582af16e7a", .name = "colorSpaceConversion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpaceConversion\",\"static\":false,\"special\":[],\"type\":\"ColorSpaceConversion\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ColorSpaceConversion", .kind = .enum, .native_kind = .enum, .idl = "ColorSpaceConversion", .name = "ColorSpaceConversion", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "webcodecs.idl", .source_line = 505, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"ImageBufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/ImageBufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "ImageBufferSource", .name = "ImageBufferSource", .nullable = false, .target = &.{ .id = "union/7f2e48c0e53884be83b3c1fa", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 504, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/desiredHeight/1e6bf5d6458a0e49fadbe79a", .name = "desiredHeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"desiredHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 507, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/desiredWidth/d3810e4e66ee4cba4c731cea", .name = "desiredWidth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"desiredWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 506, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/preferAnimation/e9814ddac8fc62a24d213570", .name = "preferAnimation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"preferAnimation\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 508, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/transfer/becf35786b4bc5454c651b8f", .name = "transfer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transfer\",\"static\":false,\"special\":[],\"type\":\"sequence<ArrayBuffer>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webcodecs.idl", .source_line = 509, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageDecoderInit/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 503, .structural_status = .integrated }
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
