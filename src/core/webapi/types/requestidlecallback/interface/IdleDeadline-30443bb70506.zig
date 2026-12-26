// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: requestidlecallback.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IdleDeadline",
    .name = "IdleDeadline",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "requestidlecallback.idl",
    .source_line = 15,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "IdleDeadline/attribute/didTimeout/e2b0fcb8b4a4f913a44658fe", .name = "didTimeout", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"didTimeout\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "requestidlecallback.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "IdleDeadline/operation/timeRemaining/7ebb9df6be3de4cf5fa889b2", .name = "timeRemaining", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"timeRemaining\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":\"DOMHighResTimeStamp\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "requestidlecallback.idl", .source_line = 16, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/scheduling-apis/IdleDeadline.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
