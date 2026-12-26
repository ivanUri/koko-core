// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/TextEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TextEvent";
pub const definition_id = "webref/interface/TextEvent";
pub const missing_members = &.{
    structural.Member{ .id = "TextEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "uievents.idl", .source_line = 157, .structural_status = .integrated },
    structural.Member{ .id = "TextEvent/operation/initTextEvent/686615d93481ee70e55a4fd6", .name = "initTextEvent", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"initTextEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]},{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]},{\"type\":\"Window?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"undefined\\\"\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "uievents.idl", .source_line = 158, .structural_status = .integrated },
};
