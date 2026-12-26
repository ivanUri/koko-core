// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: portals.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PortalActivateEvent",
    .name = "PortalActivateEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "portals.idl",
    .source_line = 37,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PortalActivateEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "portals.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "PortalActivateEvent/constructor/constructor/6b026030d56ae6f5e3a1ee74", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PortalActivateEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PortalActivateEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PortalActivateEventInit", .name = "PortalActivateEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "portals.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "PortalActivateEvent/operation/adoptPredecessor/0694339def1dced69a757240", .name = "adoptPredecessor", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"adoptPredecessor\",\"static\":false,\"special\":[],\"type\":\"HTMLPortalElement\",\"returnType\":\"HTMLPortalElement\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLPortalElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLPortalElement", .name = "HTMLPortalElement", .nullable = false }, .return_type = .{ .id = "webref/interface/HTMLPortalElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLPortalElement", .name = "HTMLPortalElement", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "portals.idl", .source_line = 41, .structural_status = .integrated }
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
