// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PushSubscriptionOptions",
    .name = "PushSubscriptionOptions",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 27,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PushSubscriptionOptions/attribute/applicationServerKey/a294480dfe2a4151e8713bba", .name = "applicationServerKey", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"applicationServerKey\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscriptionOptions/attribute/userVisibleOnly/d138b7271941f137a52a2ff3", .name = "userVisibleOnly", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"userVisibleOnly\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 28, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
