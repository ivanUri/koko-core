// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:65
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PushMessageData",
    .name = "PushMessageData",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 65,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PushMessageData/operation/arrayBuffer/168dfbac3a58e2040105f9ac", .name = "arrayBuffer", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"arrayBuffer\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":\"ArrayBuffer\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 66, .structural_status = .integrated },
        structural.Member{ .id = "PushMessageData/operation/blob/ac6bf7b13a3eab6f3a13759b", .name = "blob", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"blob\",\"static\":false,\"special\":[],\"type\":\"Blob\",\"returnType\":\"Blob\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .return_type = .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "PushMessageData/operation/bytes/77435be1e93f31146449bd13", .name = "bytes", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"bytes\",\"static\":false,\"special\":[],\"type\":\"Uint8Array\",\"returnType\":\"Uint8Array\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false }, .return_type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 68, .structural_status = .integrated },
        structural.Member{ .id = "PushMessageData/operation/json/3cfd18d33f38d66fdc6a7c82", .name = "json", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"json\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":\"any\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 69, .structural_status = .integrated },
        structural.Member{ .id = "PushMessageData/operation/text/ce7133e46abffbba2f82a7fc", .name = "text", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"text\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":\"USVString\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 70, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
