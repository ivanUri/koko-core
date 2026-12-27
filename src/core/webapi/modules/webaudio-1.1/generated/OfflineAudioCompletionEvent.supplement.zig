// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/OfflineAudioCompletionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "OfflineAudioCompletionEvent";
pub const definition_id = "webref/interface/OfflineAudioCompletionEvent";
pub const owner = "src/core/webapi/modules/event/OfflineAudioCompletionEvent.zig";
pub const missing_members = &.{
    structural.Member{ .id = "OfflineAudioCompletionEvent/constructor/constructor/423f0205c002017a7a53be9c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"OfflineAudioCompletionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/OfflineAudioCompletionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "OfflineAudioCompletionEventInit", .name = "OfflineAudioCompletionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webaudio-1.1.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "OfflineAudioCompletionEvent/attribute/renderedBuffer/6df2f8e6aab8cc95f428ba0a", .name = "renderedBuffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"renderedBuffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webaudio-1.1.json", .source_line = 0, .structural_status = .typed },
};
