// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/MIDIMessageEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MIDIMessageEvent";
pub const definition_id = "webref/interface/MIDIMessageEvent";
pub const owner = "src/core/webapi/modules/event/data/MIDIMessageEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "MIDIMessageEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"Uint8Array?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webmidi.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MIDIMessageEvent/constructor/constructor/d24eb9f997e06cd02892e75e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MIDIMessageEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/MIDIMessageEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MIDIMessageEventInit", .name = "MIDIMessageEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webmidi.json", .source_line = 0, .structural_status = .typed },
};
