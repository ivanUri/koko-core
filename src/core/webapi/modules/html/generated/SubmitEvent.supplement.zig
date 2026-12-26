// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/SubmitEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "SubmitEvent";
pub const definition_id = "webref/interface/SubmitEvent";
pub const missing_members = &.{
    structural.Member{ .id = "SubmitEvent/attribute/submitter/64e6df846ab0d3164a35385b", .name = "submitter", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"submitter\",\"static\":false,\"special\":[],\"type\":\"HTMLElement?\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "HTMLElement?" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 1216, .structural_status = .integrated },
    structural.Member{ .id = "SubmitEvent/constructor/constructor/09406cd4e660a627cce722ba", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SubmitEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 1214, .structural_status = .integrated },
};
