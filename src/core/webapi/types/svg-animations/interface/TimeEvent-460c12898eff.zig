// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: svg-animations.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TimeEvent",
    .name = "TimeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "svg-animations.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TimeEvent/attribute/detail/34009eb3c2ccaa7a5f211028", .name = "detail", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"detail\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "svg-animations.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "TimeEvent/attribute/view/ab3a44f7d1af887c1b4a0d9c", .name = "view", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"view\",\"static\":false,\"special\":[],\"type\":\"WindowProxy?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/WindowProxy", .kind = .external, .native_kind = .reference, .idl = "WindowProxy", .name = "WindowProxy", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "svg-animations.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "TimeEvent/operation/initTimeEvent/ce187293880f3e0f45aa0b4c", .name = "initTimeEvent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"initTimeEvent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"Window?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"long\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "typeArg", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "viewArg", .type = .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" }, .{ .name = "detailArg", .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "svg-animations.idl", .source_line = 12, .structural_status = .integrated }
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
