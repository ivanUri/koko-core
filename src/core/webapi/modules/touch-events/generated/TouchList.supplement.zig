// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/TouchList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TouchList";
pub const definition_id = "webref/interface/TouchList";
pub const owner = "src/core/webapi/modules/event/TouchList.zig";
pub const missing_members = &.{
    structural.Member{ .id = "TouchList/special-operation/item/cce6e9bef513a5219e0fa431", .name = "item", .kind = .special_operation, .signature = "{\"kind\":\"special-operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Touch?\",\"returnType\":\"Touch?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Touch", .kind = .interface, .native_kind = .reference, .idl = "Touch", .name = "Touch", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/touch-events.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "TouchList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/touch-events.json", .source_line = 0, .structural_status = .typed },
};
