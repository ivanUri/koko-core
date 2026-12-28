// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/IDBVersionChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "IDBVersionChangeEvent";
pub const definition_id = "webref/interface/IDBVersionChangeEvent";
pub const owner = "src/core/webapi/modules/event/data/IDBVersionChangeEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "IDBVersionChangeEvent/attribute/newVersion/69bef8e28015ac1d08b04dbc", .name = "newVersion", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"newVersion\",\"static\":false,\"special\":[],\"type\":\"unsigned long long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/IndexedDB-3.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "IDBVersionChangeEvent/attribute/oldVersion/b750e12078de084420335085", .name = "oldVersion", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"oldVersion\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/IndexedDB-3.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "IDBVersionChangeEvent/constructor/constructor/b9039317eacf5a47ffd3dc1f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"IDBVersionChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/IDBVersionChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "IDBVersionChangeEventInit", .name = "IDBVersionChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/IndexedDB-3.json", .source_line = 0, .structural_status = .typed },
};
