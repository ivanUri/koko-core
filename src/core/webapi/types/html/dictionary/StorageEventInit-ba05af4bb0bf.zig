// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2912
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/StorageEventInit",
    .name = "StorageEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2912,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/StorageEventInit/dictionary-member/key/35dae75da807aa1a342857e0", .name = "key", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"key\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2913, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageEventInit/dictionary-member/newValue/378522f3a63576de9091d8c9", .name = "newValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"newValue\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2915, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageEventInit/dictionary-member/oldValue/3e22fb652b4ac072cde71daa", .name = "oldValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"oldValue\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2914, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageEventInit/dictionary-member/storageArea/99dc195227ca11570392da16", .name = "storageArea", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"storageArea\",\"static\":false,\"special\":[],\"type\":\"Storage?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Storage", .kind = .interface, .native_kind = .reference, .idl = "Storage", .name = "Storage", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2917, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageEventInit/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "html.idl", .source_line = 2916, .structural_status = .integrated }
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
