// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/MediaKeyMessageEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MediaKeyMessageEvent";
pub const definition_id = "webref/interface/MediaKeyMessageEvent";
pub const owner = "src/core/webapi/modules/event/data/MediaKeyMessageEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "MediaKeyMessageEvent/attribute/message/290bfd568940aaee391a01cf", .name = "message", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/encrypted-media-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaKeyMessageEvent/attribute/messageType/7472a4fad50d66f4743d6d31", .name = "messageType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"messageType\",\"static\":false,\"special\":[],\"type\":\"MediaKeyMessageType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaKeyMessageType", .kind = .@"enum", .native_kind = .@"enum", .idl = "MediaKeyMessageType", .name = "MediaKeyMessageType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/encrypted-media-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaKeyMessageEvent/constructor/constructor/0940f38c9f4b727537e642cb", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaKeyMessageEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/MediaKeyMessageEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaKeyMessageEventInit", .name = "MediaKeyMessageEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/encrypted-media-2.json", .source_line = 0, .structural_status = .typed },
};
