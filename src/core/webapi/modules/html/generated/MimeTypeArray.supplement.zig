// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/html/PluginArray.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MimeTypeArray";
pub const definition_id = "webref/interface/MimeTypeArray";
pub const missing_members = &.{
    structural.Member{ .id = "MimeTypeArray/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2605, .structural_status = .integrated },
    structural.Member{ .id = "MimeTypeArray/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"MimeType?\",\"returnType\":\"MimeType?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "MimeType?" }, .return_type = .{ .kind = .unknown, .idl = "MimeType?" }, .source_file = "html.idl", .source_line = 2606, .structural_status = .integrated },
    structural.Member{ .id = "MimeTypeArray/operation/namedItem/91b65dbbbdbac4e5f766ebff", .name = "namedItem", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"MimeType?\",\"returnType\":\"MimeType?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "MimeType?" }, .return_type = .{ .kind = .unknown, .idl = "MimeType?" }, .source_file = "html.idl", .source_line = 2607, .structural_status = .integrated },
};
