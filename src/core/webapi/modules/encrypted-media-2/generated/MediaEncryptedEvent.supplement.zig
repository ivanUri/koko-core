// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/MediaEncryptedEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MediaEncryptedEvent";
pub const definition_id = "webref/interface/MediaEncryptedEvent";
pub const owner = "src/core/webapi/modules/event/data/MediaEncryptedEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "MediaEncryptedEvent/attribute/initData/b8018c012c0a8307ae24767a", .name = "initData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"initData\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/encrypted-media-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaEncryptedEvent/attribute/initDataType/fdf1338466395c273bc1059d", .name = "initDataType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"initDataType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/encrypted-media-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaEncryptedEvent/constructor/constructor/d46045e68a11e9133de99883", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaEncryptedEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/MediaEncryptedEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaEncryptedEventInit", .name = "MediaEncryptedEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/encrypted-media-2.json", .source_line = 0, .structural_status = .typed },
};
