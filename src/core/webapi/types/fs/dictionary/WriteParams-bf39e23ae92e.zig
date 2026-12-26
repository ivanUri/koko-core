// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fs.idl:61
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WriteParams",
    .name = "WriteParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fs.idl",
    .source_line = 61,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/WriteParams/dictionary-member/position/00e0d0636c459a2393a4f99b", .name = "position", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"position\",\"static\":false,\"special\":[],\"type\":\"unsigned long long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fs.idl", .source_line = 64, .structural_status = .integrated },
        .{ .id = "dictionary/WriteParams/dictionary-member/size/49833f612d8124caa34e4e64", .name = "size", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"unsigned long long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fs.idl", .source_line = 63, .structural_status = .integrated },
        .{ .id = "dictionary/WriteParams/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"WriteCommandType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "WriteCommandType", .name = "WriteCommandType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fs.idl", .source_line = 62, .structural_status = .integrated },
        .{ .id = "dictionary/WriteParams/operation/anonymous/358d49b4603848e74e324da2", .name = "", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(BufferSource or Blob or USVString)?\",\"returnType\":\"(BufferSource or Blob or USVString)?\",\"arguments\":[{\"type\":\"BufferSource or Blob or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .arguments = &.{ .{ .name = "USVString", .type = .{ .kind = .external, .native_kind = .reference, .idl = "BufferSource or Blob or", .name = "BufferSource or Blob or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fs.idl", .source_line = 65, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
