// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: presentation-api.idl:75
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PresentationConnectionCloseEvent",
    .name = "PresentationConnectionCloseEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "presentation-api.idl",
    .source_line = 75,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PresentationConnectionCloseEvent/attribute/message/290bfd568940aaee391a01cf", .name = "message", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "PresentationConnectionCloseEvent/attribute/reason/89242c4d17e46cd427f27e4f", .name = "reason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"PresentationConnectionCloseReason\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PresentationConnectionCloseReason", .kind = .enum, .native_kind = .enum, .idl = "PresentationConnectionCloseReason", .name = "PresentationConnectionCloseReason", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "PresentationConnectionCloseEvent/constructor/constructor/c2ef56fd37356acc7844767f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PresentationConnectionCloseEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PresentationConnectionCloseEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PresentationConnectionCloseEventInit", .name = "PresentationConnectionCloseEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "presentation-api.idl", .source_line = 76, .structural_status = .integrated }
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
