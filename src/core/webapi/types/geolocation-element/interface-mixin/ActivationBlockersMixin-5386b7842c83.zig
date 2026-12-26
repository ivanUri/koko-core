// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation-element.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/ActivationBlockersMixin",
    .name = "ActivationBlockersMixin",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "geolocation-element.idl",
    .source_line = 20,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/ActivationBlockersMixin/attribute/invalidReason/9c77ef3572fa9e933179acc9", .name = "invalidReason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"invalidReason\",\"static\":false,\"special\":[],\"type\":\"ActivationBlockersMixinBlockerReason\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ActivationBlockersMixinBlockerReason", .kind = .enum, .native_kind = .enum, .idl = "ActivationBlockersMixinBlockerReason", .name = "ActivationBlockersMixinBlockerReason", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ActivationBlockersMixin/attribute/isValid/fde5376d4c842420857aaab5", .name = "isValid", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isValid\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ActivationBlockersMixin/attribute/onvalidationstatuschange/ccc9846f9cf300532c4cdab8", .name = "onvalidationstatuschange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onvalidationstatuschange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 23, .structural_status = .integrated }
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
