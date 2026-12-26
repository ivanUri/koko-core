// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:227
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/ServiceEventHandlers",
    .name = "ServiceEventHandlers",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 227,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/ServiceEventHandlers/attribute/onserviceadded/b1a5bbee00d01127020f886a", .name = "onserviceadded", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onserviceadded\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 228, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ServiceEventHandlers/attribute/onservicechanged/b1efa4315feb29ec54b84c08", .name = "onservicechanged", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onservicechanged\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 229, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ServiceEventHandlers/attribute/onserviceremoved/c368a3697c844a8999751265", .name = "onserviceremoved", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onserviceremoved\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 230, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
