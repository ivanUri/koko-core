// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/InputEvent",
    .name = "InputEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 29,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "UIEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "InputEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "uievents.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "InputEvent/attribute/dataTransfer/1648c8f6cb462d058980db38", .name = "dataTransfer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dataTransfer\",\"static\":false,\"special\":[],\"type\":\"DataTransfer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DataTransfer", .kind = .interface, .native_kind = .reference, .idl = "DataTransfer", .name = "DataTransfer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "input-events.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "InputEvent/attribute/inputType/020ac702427830c6225cfc75", .name = "inputType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "uievents.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "InputEvent/attribute/isComposing/8e66a39f39c29be88adf067f", .name = "isComposing", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isComposing\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "uievents.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "InputEvent/constructor/constructor/11df95ea15612f84f7e292e8", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"InputEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/InputEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "InputEventInit", .name = "InputEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "uievents.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "InputEvent/operation/getTargetRanges/64fac87a1e1c310548d92a7c", .name = "getTargetRanges", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTargetRanges\",\"static\":false,\"special\":[],\"type\":\"sequence<StaticRange>\",\"returnType\":\"sequence<StaticRange>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/StaticRange", .kind = .interface, .native_kind = .reference, .idl = "StaticRange", .name = "StaticRange", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/StaticRange", .kind = .interface, .native_kind = .reference, .idl = "StaticRange", .name = "StaticRange", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "input-events.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/InputEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
