// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CryptoKey",
    .name = "CryptoKey",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 34,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CryptoKey/attribute/algorithm/802713624139b54ef85974eb", .name = "algorithm", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"algorithm\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "CryptoKey/attribute/extractable/782360a9d077e5053674ed93", .name = "extractable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"extractable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "CryptoKey/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"KeyType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/KeyType", .kind = .enum, .native_kind = .enum, .idl = "KeyType", .name = "KeyType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "CryptoKey/attribute/usages/1d2f75c76c6d5384aab00e62", .name = "usages", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"usages\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 38, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/webcrypto/CryptoKey.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
