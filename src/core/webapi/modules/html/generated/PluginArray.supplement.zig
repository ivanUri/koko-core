// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/base/PluginArray.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PluginArray";
pub const definition_id = "webref/interface/PluginArray";
pub const missing_members = &.{
    structural.Member{ .id = "PluginArray/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2597, .structural_status = .integrated },
    structural.Member{ .id = "PluginArray/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Plugin?\",\"returnType\":\"Plugin?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Plugin?" }, .return_type = .{ .kind = .unknown, .idl = "Plugin?" }, .source_file = "html.idl", .source_line = 2598, .structural_status = .integrated },
    structural.Member{ .id = "PluginArray/operation/namedItem/91b65dbbbdbac4e5f766ebff", .name = "namedItem", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Plugin?\",\"returnType\":\"Plugin?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Plugin?" }, .return_type = .{ .kind = .unknown, .idl = "Plugin?" }, .source_file = "html.idl", .source_line = 2599, .structural_status = .integrated },
    structural.Member{ .id = "PluginArray/operation/refresh/a24298b57f94e2556a8c3ff5", .name = "refresh", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"refresh\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "html.idl", .source_line = 2596, .structural_status = .integrated },
};
