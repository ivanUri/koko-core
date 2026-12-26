// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-locks.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LockManager",
    .name = "LockManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-locks.idl",
    .source_line = 14,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LockManager/operation/query/59e66754d552f7312e0a9a02", .name = "query", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"Promise<LockManagerSnapshot>\",\"returnType\":\"Promise<LockManagerSnapshot>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LockManagerSnapshot", .kind = .dictionary, .native_kind = .dictionary, .idl = "LockManagerSnapshot", .name = "LockManagerSnapshot", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/LockManagerSnapshot", .kind = .dictionary, .native_kind = .dictionary, .idl = "LockManagerSnapshot", .name = "LockManagerSnapshot", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "web-locks.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "LockManager/operation/request/3fcb347b36af3c0674c8559b", .name = "request", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":\"Promise<any>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"LockOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"LockGrantedCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/LockOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "LockOptions", .name = "LockOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "callback", .type = .{ .id = "webref/callback/LockGrantedCallback", .kind = .callback, .native_kind = .callback, .idl = "LockGrantedCallback", .name = "LockGrantedCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-locks.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "LockManager/operation/request/9297bb7c6573c6afb4573564", .name = "request", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":\"Promise<any>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"LockGrantedCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "callback", .type = .{ .id = "webref/callback/LockGrantedCallback", .kind = .callback, .native_kind = .callback, .idl = "LockGrantedCallback", .name = "LockGrantedCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-locks.idl", .source_line = 15, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
