// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: websockets.idl:36
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CloseEvent",
    .name = "CloseEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "websockets.idl",
    .source_line = 36,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CloseEvent/attribute/code/df43a45b85367a1117c5b44b", .name = "code", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "websockets.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "CloseEvent/attribute/reason/89242c4d17e46cd427f27e4f", .name = "reason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "websockets.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "CloseEvent/attribute/wasClean/cf657fd38dfdac99f7c040b5", .name = "wasClean", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"wasClean\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "websockets.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "CloseEvent/constructor/constructor/be5f68a79dce85a2755c10c9", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CloseEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/CloseEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "CloseEventInit", .name = "CloseEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "websockets.idl", .source_line = 37, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/CloseEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
