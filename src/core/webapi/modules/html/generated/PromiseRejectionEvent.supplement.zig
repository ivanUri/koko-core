// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/PromiseRejectionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PromiseRejectionEvent";
pub const definition_id = "webref/interface/PromiseRejectionEvent";
pub const owner = "src/core/webapi/modules/event/PromiseRejectionEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PromiseRejectionEvent/attribute/promise/4c0ea742a9ac8ea7d5f20478", .name = "promise", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"promise\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2226, .structural_status = .typed },
    structural.Member{ .id = "PromiseRejectionEvent/attribute/reason/89242c4d17e46cd427f27e4f", .name = "reason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2227, .structural_status = .typed },
    structural.Member{ .id = "PromiseRejectionEvent/constructor/constructor/cd23bf05e5075d4acdc5e49a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PromiseRejectionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PromiseRejectionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PromiseRejectionEventInit", .name = "PromiseRejectionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2224, .structural_status = .typed },
};
