// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: soft-navigations.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/InteractionContentfulPaint",
    .name = "InteractionContentfulPaint",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "soft-navigations.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "PerformanceEntry",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "InteractionContentfulPaint/attribute/interactionId/aff4d28b6b1bd614742155fb", .name = "interactionId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interactionId\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "soft-navigations.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "InteractionContentfulPaint/attribute/largestContentfulPaint/cbb9ad5f3c14bb6b8b46f945", .name = "largestContentfulPaint", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"largestContentfulPaint\",\"static\":false,\"special\":[],\"type\":\"LargestContentfulPaint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/LargestContentfulPaint", .kind = .interface, .native_kind = .reference, .idl = "LargestContentfulPaint", .name = "LargestContentfulPaint", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "soft-navigations.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "InteractionContentfulPaint/attribute/paintTime/d5f5d40ef21d3b1c2958bafd", .name = "paintTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"paintTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "paint-timing.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "InteractionContentfulPaint/attribute/presentationTime/4895a929e16c4d5a73aeab65", .name = "presentationTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"presentationTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = true, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "paint-timing.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "InteractionContentfulPaint/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "soft-navigations.idl", .source_line = 16, .structural_status = .integrated }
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
