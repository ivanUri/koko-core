// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/fileapi/FileList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "FileList";
pub const definition_id = "webref/interface/FileList";
pub const missing_members = &.{
    structural.Member{ .id = "FileList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "FileAPI.idl", .source_line = 52, .structural_status = .integrated },
    structural.Member{ .id = "FileList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"File?\",\"returnType\":\"File?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "File?" }, .return_type = .{ .kind = .unknown, .idl = "File?" }, .source_file = "FileAPI.idl", .source_line = 51, .structural_status = .integrated },
};
