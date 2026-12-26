// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/collections/HTMLCollection.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HTMLCollection";
pub const definition_id = "webref/interface/HTMLCollection";
pub const missing_members = &.{
    structural.Member{ .id = "HTMLCollection/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "dom.idl", .source_line = 169, .structural_status = .integrated },
    structural.Member{ .id = "HTMLCollection/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Element?\",\"returnType\":\"Element?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Element?" }, .return_type = .{ .kind = .unknown, .idl = "Element?" }, .source_file = "dom.idl", .source_line = 170, .structural_status = .integrated },
    structural.Member{ .id = "HTMLCollection/operation/namedItem/91b65dbbbdbac4e5f766ebff", .name = "namedItem", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Element?\",\"returnType\":\"Element?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Element?" }, .return_type = .{ .kind = .unknown, .idl = "Element?" }, .source_file = "dom.idl", .source_line = 171, .structural_status = .integrated },
};
