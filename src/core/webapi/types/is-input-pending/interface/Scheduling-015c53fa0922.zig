// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: is-input-pending.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Scheduling",
    .name = "Scheduling",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "is-input-pending.idl",
    .source_line = 10,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Scheduling/operation/isInputPending/5ecd4d84884400d297a44e13", .name = "isInputPending", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isInputPending\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"IsInputPendingOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "isInputPendingOptions", .type = .{ .id = "webref/dictionary/IsInputPendingOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "IsInputPendingOptions", .name = "IsInputPendingOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "is-input-pending.idl", .source_line = 11, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/scheduling-apis/scheduler_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
