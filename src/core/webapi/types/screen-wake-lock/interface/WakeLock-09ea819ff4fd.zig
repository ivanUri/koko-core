// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: screen-wake-lock.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WakeLock",
    .name = "WakeLock",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "screen-wake-lock.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "WakeLock/operation/request/de201cc2d15fcc517b2d77ea", .name = "request", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<WakeLockSentinel>\",\"returnType\":\"Promise<WakeLockSentinel>\",\"arguments\":[{\"type\":\"WakeLockType\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"screen\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "webref/interface/WakeLockSentinel", .kind = .interface, .native_kind = .reference, .idl = "WakeLockSentinel", .name = "WakeLockSentinel", .nullable = false }} }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "webref/interface/WakeLockSentinel", .kind = .interface, .native_kind = .reference, .idl = "WakeLockSentinel", .name = "WakeLockSentinel", .nullable = false }} }, .arguments = &.{.{ .name = "type", .type = .{ .id = "webref/enum/WakeLockType", .kind = .@"enum", .native_kind = .@"enum", .idl = "WakeLockType", .name = "WakeLockType", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"screen\"", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "screen-wake-lock.idl", .source_line = 13, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
