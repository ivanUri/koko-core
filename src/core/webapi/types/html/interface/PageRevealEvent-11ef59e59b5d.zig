// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2161
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PageRevealEvent",
    .name = "PageRevealEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2161,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PageRevealEvent/attribute/viewTransition/00383a9bce19c61790df4805", .name = "viewTransition", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewTransition\",\"static\":false,\"special\":[],\"type\":\"ViewTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ViewTransition", .kind = .interface, .native_kind = .reference, .idl = "ViewTransition", .name = "ViewTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2163, .structural_status = .integrated },
        structural.Member{ .id = "PageRevealEvent/constructor/constructor/eda4ecf7ebf5393bb6a69593", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PageRevealEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PageRevealEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PageRevealEventInit", .name = "PageRevealEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2162, .structural_status = .integrated }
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
