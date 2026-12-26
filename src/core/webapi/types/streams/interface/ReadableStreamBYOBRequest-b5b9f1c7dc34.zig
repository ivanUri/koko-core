// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:116
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ReadableStreamBYOBRequest",
    .name = "ReadableStreamBYOBRequest",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 116,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ReadableStreamBYOBRequest/attribute/view/ab3a44f7d1af887c1b4a0d9c", .name = "view", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"view\",\"static\":false,\"special\":[],\"type\":\"Uint8Array?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Uint8Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "ReadableStreamBYOBRequest/operation/respond/f428bf71688c6253e9a2aaa4", .name = "respond", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"respond\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"unsigned long long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[{\"name\":\"EnforceRange\"}]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "bytesWritten", .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[{\"name\":\"EnforceRange\"}]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 119, .structural_status = .integrated },
        structural.Member{ .id = "ReadableStreamBYOBRequest/operation/respondWithNewView/82a3459666df6e1837c06b96", .name = "respondWithNewView", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"respondWithNewView\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"ArrayBufferView\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "view", .type = .{ .id = "webref/typedef/ArrayBufferView", .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = &.{ .id = "union/95c0345be9e62b578599f5e1", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 120, .structural_status = .integrated }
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
