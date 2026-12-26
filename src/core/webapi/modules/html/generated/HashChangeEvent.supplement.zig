// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/HashChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HashChangeEvent";
pub const definition_id = "webref/interface/HashChangeEvent";
pub const missing_members = &.{
    structural.Member{ .id = "HashChangeEvent/attribute/newURL/e5140a8d0b6465db901e7c16", .name = "newURL", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"newURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2140, .structural_status = .integrated },
    structural.Member{ .id = "HashChangeEvent/attribute/oldURL/8d9c8498a5f3b657726b76e0", .name = "oldURL", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"oldURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2139, .structural_status = .integrated },
    structural.Member{ .id = "HashChangeEvent/constructor/constructor/5946a209b5a95423f180aab8", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"HashChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2137, .structural_status = .integrated },
};
