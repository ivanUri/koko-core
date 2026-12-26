// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/indexeddb/idb.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DOMStringList";
pub const definition_id = "webref/interface/DOMStringList";
pub const missing_members = &.{
    structural.Member{ .id = "DOMStringList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 40, .structural_status = .integrated },
    structural.Member{ .id = "DOMStringList/operation/contains/8c3a4f52c58df2f39a271b1e", .name = "contains", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"contains\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "boolean" }, .source_file = "html.idl", .source_line = 42, .structural_status = .integrated },
    structural.Member{ .id = "DOMStringList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"DOMString?\",\"returnType\":\"DOMString?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "DOMString?" }, .return_type = .{ .kind = .unknown, .idl = "DOMString?" }, .source_file = "html.idl", .source_line = 41, .structural_status = .integrated },
};
