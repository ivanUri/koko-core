// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/scheduler_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Scheduling";
pub const definition_id = "webref/interface/Scheduling";
pub const owner = "src/core/webapi/modules/scheduling-apis/scheduler_api.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "Scheduling/operation/isInputPending/5ecd4d84884400d297a44e13", .name = "isInputPending", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isInputPending\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"IsInputPendingOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "isInputPendingOptions", .type = .{ .id = "webref/dictionary/IsInputPendingOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "IsInputPendingOptions", .name = "IsInputPendingOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/is-input-pending.json", .source_line = 0, .structural_status = .typed },
};
