// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation-element.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/PowerfulFeatureObserver",
    .name = "PowerfulFeatureObserver",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "geolocation-element.idl",
    .source_line = 35,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/PowerfulFeatureObserver/attribute/initialPermissionStatus/a5a7bfdd4bbd49bfc3ee02da", .name = "initialPermissionStatus", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"initialPermissionStatus\",\"static\":false,\"special\":[],\"type\":\"PermissionState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/PowerfulFeatureObserver/attribute/onpromptaction/27eb02a0f6202602f8612ad7", .name = "onpromptaction", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onpromptaction\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/PowerfulFeatureObserver/attribute/onpromptdismiss/ce53a98d5f7b4b784aee9d18", .name = "onpromptdismiss", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onpromptdismiss\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/PowerfulFeatureObserver/attribute/permissionStatus/483d65661b7762b2fa743870", .name = "permissionStatus", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"permissionStatus\",\"static\":false,\"special\":[],\"type\":\"PermissionState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation-element.idl", .source_line = 37, .structural_status = .integrated }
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
