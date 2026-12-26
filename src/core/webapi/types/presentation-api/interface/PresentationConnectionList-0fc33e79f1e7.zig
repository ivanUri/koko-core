// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: presentation-api.idl:92
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PresentationConnectionList",
    .name = "PresentationConnectionList",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "presentation-api.idl",
    .source_line = 92,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PresentationConnectionList/attribute/connections/a220f0832e6005246bb03ee7", .name = "connections", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"connections\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<PresentationConnection>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/PresentationConnection", .kind = .interface, .native_kind = .reference, .idl = "PresentationConnection", .name = "PresentationConnection", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 93, .structural_status = .integrated },
        structural.Member{ .id = "PresentationConnectionList/attribute/onconnectionavailable/138b487d0823d6315756b471", .name = "onconnectionavailable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onconnectionavailable\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 94, .structural_status = .integrated }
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
