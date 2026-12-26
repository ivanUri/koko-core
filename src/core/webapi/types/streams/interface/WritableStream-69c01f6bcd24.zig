// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:124
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WritableStream",
    .name = "WritableStream",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 124,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WritableStream/attribute/locked/2ecb23b1a0e5f09719fe2819", .name = "locked", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"locked\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 127, .structural_status = .integrated },
        structural.Member{ .id = "WritableStream/constructor/constructor/96c0831a555b280a710c986b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"object\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"QueuingStrategy\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "underlyingSink", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "strategy", .type = .{ .id = "webref/dictionary/QueuingStrategy", .kind = .dictionary, .native_kind = .dictionary, .idl = "QueuingStrategy", .name = "QueuingStrategy", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 125, .structural_status = .integrated },
        structural.Member{ .id = "WritableStream/operation/abort/027e61c88908d83ef92e53e2", .name = "abort", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"abort\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "reason", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 129, .structural_status = .integrated },
        structural.Member{ .id = "WritableStream/operation/close/650ba57d587081f7dc0e2fc7", .name = "close", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"close\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 130, .structural_status = .integrated },
        structural.Member{ .id = "WritableStream/operation/getWriter/1813a9b6d858aa6413b165b0", .name = "getWriter", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getWriter\",\"static\":false,\"special\":[],\"type\":\"WritableStreamDefaultWriter\",\"returnType\":\"WritableStreamDefaultWriter\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WritableStreamDefaultWriter", .kind = .interface, .native_kind = .reference, .idl = "WritableStreamDefaultWriter", .name = "WritableStreamDefaultWriter", .nullable = false }, .return_type = .{ .id = "webref/interface/WritableStreamDefaultWriter", .kind = .interface, .native_kind = .reference, .idl = "WritableStreamDefaultWriter", .name = "WritableStreamDefaultWriter", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 131, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/streams/WritableStream.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
