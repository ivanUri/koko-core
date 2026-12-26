// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:192
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TransformStreamDefaultController",
    .name = "TransformStreamDefaultController",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 192,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TransformStreamDefaultController/attribute/desiredSize/3d1d2303a7f13a5c7241c1a2", .name = "desiredSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"desiredSize\",\"static\":false,\"special\":[],\"type\":\"unrestricted double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 193, .structural_status = .integrated },
        structural.Member{ .id = "TransformStreamDefaultController/operation/enqueue/d222e82ccee1c77a7a89b9cd", .name = "enqueue", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"enqueue\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "chunk", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 195, .structural_status = .integrated },
        structural.Member{ .id = "TransformStreamDefaultController/operation/error/e7ec6fe8dae1686ae118125d", .name = "error", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "reason", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 196, .structural_status = .integrated },
        structural.Member{ .id = "TransformStreamDefaultController/operation/terminate/81a43cde6cffd7eb71b3f2a2", .name = "terminate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"terminate\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 197, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/streams/TransformStream.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
