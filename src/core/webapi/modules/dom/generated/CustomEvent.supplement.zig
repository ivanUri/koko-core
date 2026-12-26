// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/CustomEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CustomEvent";
pub const definition_id = "webref/interface/CustomEvent";
pub const missing_members = &.{
    structural.Member{ .id = "CustomEvent/attribute/detail/34009eb3c2ccaa7a5f211028", .name = "detail", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"detail\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "any" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "dom.idl", .source_line = 53, .structural_status = .integrated },
    structural.Member{ .id = "CustomEvent/constructor/constructor/60cbe16bf274bd4313c8a5cc", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CustomEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "dom.idl", .source_line = 51, .structural_status = .integrated },
    structural.Member{ .id = "CustomEvent/operation/initCustomEvent/d53b1c201d03ad5f5be1f5a3", .name = "initCustomEvent", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"initCustomEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]},{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]},{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "dom.idl", .source_line = 55, .structural_status = .integrated },
};
