// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/collections/NodeList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "NodeList";
pub const definition_id = "webref/interface/NodeList";
pub const missing_members = &.{
    structural.Member{ .id = "NodeList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "dom.idl", .source_line = 163, .structural_status = .integrated },
    structural.Member{ .id = "NodeList/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .unknown, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "Node" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "dom.idl", .source_line = 164, .structural_status = .integrated },
    structural.Member{ .id = "NodeList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Node?\",\"returnType\":\"Node?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Node?" }, .return_type = .{ .kind = .unknown, .idl = "Node?" }, .source_file = "dom.idl", .source_line = 162, .structural_status = .integrated },
};
