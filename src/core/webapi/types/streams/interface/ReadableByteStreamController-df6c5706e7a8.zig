// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:106
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ReadableByteStreamController",
    .name = "ReadableByteStreamController",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 106,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ReadableByteStreamController/attribute/byobRequest/98990e6ac3d26c603295b1f6", .name = "byobRequest", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"byobRequest\",\"static\":false,\"special\":[],\"type\":\"ReadableStreamBYOBRequest?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ReadableStreamBYOBRequest", .kind = .interface, .native_kind = .reference, .idl = "ReadableStreamBYOBRequest", .name = "ReadableStreamBYOBRequest", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 107, .structural_status = .integrated },
        structural.Member{ .id = "ReadableByteStreamController/attribute/desiredSize/3d1d2303a7f13a5c7241c1a2", .name = "desiredSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"desiredSize\",\"static\":false,\"special\":[],\"type\":\"unrestricted double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 108, .structural_status = .integrated },
        structural.Member{ .id = "ReadableByteStreamController/operation/close/650ba57d587081f7dc0e2fc7", .name = "close", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"close\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 110, .structural_status = .integrated },
        structural.Member{ .id = "ReadableByteStreamController/operation/enqueue/1de4d6bfc15aeef788e4bd53", .name = "enqueue", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"enqueue\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"ArrayBufferView\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "chunk", .type = .{ .id = "webref/typedef/ArrayBufferView", .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = &.{ .id = "union/95c0345be9e62b578599f5e1", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 111, .structural_status = .integrated },
        structural.Member{ .id = "ReadableByteStreamController/operation/error/e7ec6fe8dae1686ae118125d", .name = "error", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "e", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 112, .structural_status = .integrated }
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
