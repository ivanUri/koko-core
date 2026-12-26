// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/TouchList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TouchList";
pub const definition_id = "webref/interface/TouchList";
pub const missing_members = &.{
    structural.Member{ .id = "TouchList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "touch-events.idl", .source_line = 51, .structural_status = .integrated },
    structural.Member{ .id = "TouchList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Touch?\",\"returnType\":\"Touch?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Touch?" }, .return_type = .{ .kind = .unknown, .idl = "Touch?" }, .source_file = "touch-events.idl", .source_line = 52, .structural_status = .integrated },
};
