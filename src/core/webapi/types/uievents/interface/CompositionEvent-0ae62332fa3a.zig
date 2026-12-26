// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:93
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CompositionEvent",
    .name = "CompositionEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 93,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "UIEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CompositionEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "uievents.idl", .source_line = 95, .structural_status = .integrated },
        structural.Member{ .id = "CompositionEvent/constructor/constructor/a5855f7ae9579758beb2d4d7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CompositionEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/CompositionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "CompositionEventInit", .name = "CompositionEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "uievents.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "CompositionEvent/operation/initCompositionEvent/2dee41ba2d2d0b796b3d2a05", .name = "initCompositionEvent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"initCompositionEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]},{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]},{\"type\":\"WindowProxy?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "typeArg", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "bubblesArg", .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .optional = true, .variadic = false, .default_value = "false", .extended_attributes_json = "[]" }, .{ .name = "cancelableArg", .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .optional = true, .variadic = false, .default_value = "false", .extended_attributes_json = "[]" }, .{ .name = "viewArg", .type = .{ .id = "external/WindowProxy", .kind = .external, .native_kind = .reference, .idl = "WindowProxy", .name = "WindowProxy", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" }, .{ .name = "dataArg", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "uievents.idl", .source_line = 127, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/CompositionEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
