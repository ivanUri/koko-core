// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/NavigationCurrentEntryChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "NavigationCurrentEntryChangeEvent";
pub const definition_id = "webref/interface/NavigationCurrentEntryChangeEvent";
pub const missing_members = &.{
    structural.Member{ .id = "NavigationCurrentEntryChangeEvent/attribute/from/c84cb3c7b754287446483662", .name = "from", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"from\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "NavigationHistoryEntry" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2114, .structural_status = .integrated },
    structural.Member{ .id = "NavigationCurrentEntryChangeEvent/attribute/navigationType/1a906b553255da1e94d90870", .name = "navigationType", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"navigationType\",\"static\":false,\"special\":[],\"type\":\"NavigationType?\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "NavigationType?" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2113, .structural_status = .integrated },
    structural.Member{ .id = "NavigationCurrentEntryChangeEvent/constructor/constructor/d60411a549285c16b1c6f48c", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"NavigationCurrentEntryChangeEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2111, .structural_status = .integrated },
};
