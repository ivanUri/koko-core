// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FocusEvent",
    .name = "FocusEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "UIEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FocusEvent/attribute/relatedTarget/f200dca23ba9f3506214ab61", .name = "relatedTarget", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"relatedTarget\",\"static\":false,\"special\":[],\"type\":\"EventTarget?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/EventTarget", .kind = .interface, .native_kind = .reference, .idl = "EventTarget", .name = "EventTarget", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "uievents.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "FocusEvent/constructor/constructor/8d728009c5b116f5ceeb2bed", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FocusEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/FocusEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "FocusEventInit", .name = "FocusEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "uievents.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/FocusEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
