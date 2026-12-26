// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/OfflineAudioCompletionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "OfflineAudioCompletionEvent";
pub const definition_id = "webref/interface/OfflineAudioCompletionEvent";
pub const missing_members = &.{
    structural.Member{ .id = "OfflineAudioCompletionEvent/attribute/renderedBuffer/6df2f8e6aab8cc95f428ba0a", .name = "renderedBuffer", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"renderedBuffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "AudioBuffer" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webaudio.idl", .source_line = 142, .structural_status = .integrated },
    structural.Member{ .id = "OfflineAudioCompletionEvent/constructor/constructor/423f0205c002017a7a53be9c", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"OfflineAudioCompletionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webaudio.idl", .source_line = 141, .structural_status = .integrated },
};
