// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: pointerevents.idl:111
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WheelEvent",
    .name = "WheelEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "pointerevents.idl",
    .source_line = 111,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "MouseEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WheelEvent/attribute/deltaMode/6447b989e25daa3e125f6c89", .name = "deltaMode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deltaMode\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 121, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/attribute/deltaX/fcc6d923b29832f64c1c1c90", .name = "deltaX", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deltaX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 118, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/attribute/deltaY/314d5abbae57984a9e8ebe7e", .name = "deltaY", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deltaY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 119, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/attribute/deltaZ/718b2a60b425b9a1f93fe413", .name = "deltaZ", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deltaZ\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 120, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/attribute/momentum/0ea16dde753c0bae97c32a1a", .name = "momentum", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"momentum\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 122, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/constant/DOM_DELTA_LINE/628da15359496cf4f7f47b79", .name = "DOM_DELTA_LINE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"DOM_DELTA_LINE\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 115, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/constant/DOM_DELTA_PAGE/302e651c7a3d8b6e2c5a36ae", .name = "DOM_DELTA_PAGE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"DOM_DELTA_PAGE\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 116, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/constant/DOM_DELTA_PIXEL/3a380aadf278293b946de48c", .name = "DOM_DELTA_PIXEL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"DOM_DELTA_PIXEL\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointerevents.idl", .source_line = 114, .structural_status = .integrated },
        structural.Member{ .id = "WheelEvent/constructor/constructor/b27c86a2455a2d26353afa69", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"WheelEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/WheelEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "WheelEventInit", .name = "WheelEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "pointerevents.idl", .source_line = 112, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/WheelEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
