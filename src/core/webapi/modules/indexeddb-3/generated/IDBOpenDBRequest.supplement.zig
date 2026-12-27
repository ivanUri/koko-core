// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/indexeddb/idb.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "IDBOpenDBRequest";
pub const definition_id = "webref/interface/IDBOpenDBRequest";
pub const owner = "src/core/webapi/modules/indexeddb/idb.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "IDBOpenDBRequest/attribute/onblocked/3fdff8471067275045db703d", .name = "onblocked", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onblocked\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/IndexedDB-3.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "IDBOpenDBRequest/attribute/onupgradeneeded/e6f70a9e694cc7196d9d7e03", .name = "onupgradeneeded", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onupgradeneeded\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/IndexedDB-3.json", .source_line = 0, .structural_status = .typed },
};
