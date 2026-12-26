// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2149
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PageSwapEvent",
    .name = "PageSwapEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2149,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PageSwapEvent/attribute/activation/f88e39754e40bc663010622b", .name = "activation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activation\",\"static\":false,\"special\":[],\"type\":\"NavigationActivation?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationActivation", .kind = .interface, .native_kind = .reference, .idl = "NavigationActivation", .name = "NavigationActivation", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2151, .structural_status = .integrated },
        structural.Member{ .id = "PageSwapEvent/attribute/viewTransition/00383a9bce19c61790df4805", .name = "viewTransition", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewTransition\",\"static\":false,\"special\":[],\"type\":\"ViewTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ViewTransition", .kind = .interface, .native_kind = .reference, .idl = "ViewTransition", .name = "ViewTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2152, .structural_status = .integrated },
        structural.Member{ .id = "PageSwapEvent/constructor/constructor/46c258775dcf9310340465d3", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PageSwapEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PageSwapEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PageSwapEventInit", .name = "PageSwapEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2150, .structural_status = .integrated }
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
