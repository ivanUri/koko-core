// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:48
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IDBFactory",
    .name = "IDBFactory",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 48,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "IDBFactory/operation/cmp/df93e781ebebee9677f5563c", .name = "cmp", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"cmp\",\"static\":false,\"special\":[],\"type\":\"short\",\"returnType\":\"short\",\"arguments\":[{\"type\":\"any\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"any\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/short", .kind = .builtin, .native_kind = .i16, .idl = "short", .name = "short", .nullable = false }, .return_type = .{ .id = "builtin/short", .kind = .builtin, .native_kind = .i16, .idl = "short", .name = "short", .nullable = false }, .arguments = &.{ .{ .name = "first", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "second", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "IDBFactory/operation/databases/ed7b9d12c64872a636f876fd", .name = "databases", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"databases\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<IDBDatabaseInfo>>\",\"returnType\":\"Promise<sequence<IDBDatabaseInfo>>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "IDBFactory/operation/deleteDatabase/dfb0f0709e6128a8dc23c180", .name = "deleteDatabase", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"deleteDatabase\",\"static\":false,\"special\":[],\"type\":\"IDBOpenDBRequest\",\"returnType\":\"IDBOpenDBRequest\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/IDBOpenDBRequest", .kind = .interface, .native_kind = .reference, .idl = "IDBOpenDBRequest", .name = "IDBOpenDBRequest", .nullable = false }, .return_type = .{ .id = "webref/interface/IDBOpenDBRequest", .kind = .interface, .native_kind = .reference, .idl = "IDBOpenDBRequest", .name = "IDBOpenDBRequest", .nullable = false }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "IDBFactory/operation/open/4321b7d74d53dad15b3b34d9", .name = "open", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"open\",\"static\":false,\"special\":[],\"type\":\"IDBOpenDBRequest\",\"returnType\":\"IDBOpenDBRequest\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"[EnforceRange]unsigned long long\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/IDBOpenDBRequest", .kind = .interface, .native_kind = .reference, .idl = "IDBOpenDBRequest", .name = "IDBOpenDBRequest", .nullable = false }, .return_type = .{ .id = "webref/interface/IDBOpenDBRequest", .kind = .interface, .native_kind = .reference, .idl = "IDBOpenDBRequest", .name = "IDBOpenDBRequest", .nullable = false }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "version", .type = .{ .id = "external/[EnforceRange]unsigned long long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long long", .name = "[EnforceRange]unsigned long long", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 49, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/indexeddb/idb.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
