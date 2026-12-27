// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/webcrypto/CryptoKey.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CryptoKey";
pub const definition_id = "webref/interface/CryptoKey";
pub const owner = "src/core/webapi/modules/webcrypto/CryptoKey.zig";
pub const missing_members = &.{
    structural.Member{ .id = "CryptoKey/attribute/algorithm/802713624139b54ef85974eb", .name = "algorithm", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"algorithm\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webcrypto-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CryptoKey/attribute/extractable/782360a9d077e5053674ed93", .name = "extractable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"extractable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webcrypto-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CryptoKey/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"KeyType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/KeyType", .kind = .@"enum", .native_kind = .@"enum", .idl = "KeyType", .name = "KeyType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webcrypto-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CryptoKey/attribute/usages/1d2f75c76c6d5384aab00e62", .name = "usages", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"usages\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webcrypto-2.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
};
