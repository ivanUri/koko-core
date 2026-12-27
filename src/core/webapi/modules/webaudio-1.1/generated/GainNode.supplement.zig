// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/audio/audio.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "GainNode";
pub const definition_id = "webref/interface/GainNode";
pub const owner = "src/core/webapi/modules/audio/audio.zig";
pub const missing_members = &.{
    structural.Member{ .id = "GainNode/constructor/constructor/9810093cad0c7ec7d99af17c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BaseAudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GainOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "context", .type = .{ .id = "webref/interface/BaseAudioContext", .kind = .interface, .native_kind = .reference, .idl = "BaseAudioContext", .name = "BaseAudioContext", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/GainOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "GainOptions", .name = "GainOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webaudio-1.1.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "GainNode/attribute/gain/dc90d0d417271e23a5f69085", .name = "gain", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gain\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webaudio-1.1.json", .source_line = 0, .structural_status = .typed },
};
