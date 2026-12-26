// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IDBRequest",
    .name = "IDBRequest",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "IDBRequest/attribute/error/6981e73d8dbc424f29ce80fc", .name = "error", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"DOMException?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMException", .kind = .interface, .native_kind = .reference, .idl = "DOMException", .name = "DOMException", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "IDBRequest/attribute/onerror/63aa3ccd4ea524bd5609c68e", .name = "onerror", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onerror\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "IDBRequest/attribute/onsuccess/223c10be6385754d83174258", .name = "onsuccess", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onsuccess\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "IDBRequest/attribute/readyState/7bb7acc6367abd137bc37cdb", .name = "readyState", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"readyState\",\"static\":false,\"special\":[],\"type\":\"IDBRequestReadyState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/IDBRequestReadyState", .kind = .enum, .native_kind = .enum, .idl = "IDBRequestReadyState", .name = "IDBRequestReadyState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "IDBRequest/attribute/result/5bcc6134da43f4d9874a2c73", .name = "result", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"result\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "IDBRequest/attribute/source/7b0acc7872f99d5c18a4a47b", .name = "source", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"(IDBObjectStore or IDBIndex or IDBCursor)?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/283933de183d3c2680655b68", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/IDBObjectStore", .kind = .interface, .native_kind = .reference, .idl = "IDBObjectStore", .name = "IDBObjectStore", .nullable = false }, .{ .id = "webref/interface/IDBIndex", .kind = .interface, .native_kind = .reference, .idl = "IDBIndex", .name = "IDBIndex", .nullable = false }, .{ .id = "webref/interface/IDBCursor", .kind = .interface, .native_kind = .reference, .idl = "IDBCursor", .name = "IDBCursor", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "IDBRequest/attribute/transaction/d85dade528888a71f6fc51da", .name = "transaction", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transaction\",\"static\":false,\"special\":[],\"type\":\"IDBTransaction?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/IDBTransaction", .kind = .interface, .native_kind = .reference, .idl = "IDBTransaction", .name = "IDBTransaction", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 11, .structural_status = .integrated }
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
