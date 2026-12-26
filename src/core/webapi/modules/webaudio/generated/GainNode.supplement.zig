// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/audio/audio.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "GainNode";
pub const definition_id = "webref/interface/GainNode";
pub const missing_members = &.{
    structural.Member{ .id = "GainNode/attribute/gain/dc90d0d417271e23a5f69085", .name = "gain", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"gain\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "AudioParam" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webaudio.idl", .source_line = 432, .structural_status = .integrated },
    structural.Member{ .id = "GainNode/constructor/constructor/9810093cad0c7ec7d99af17c", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BaseAudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GainOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webaudio.idl", .source_line = 431, .structural_status = .integrated },
};
