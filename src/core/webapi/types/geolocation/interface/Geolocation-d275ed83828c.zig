// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Geolocation",
    .name = "Geolocation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "geolocation.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Geolocation/operation/clearWatch/eed092462feb52968ae26156", .name = "clearWatch", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"clearWatch\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "watchId", .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geolocation.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "Geolocation/operation/getCurrentPosition/b3f252136105dc8bdb579129", .name = "getCurrentPosition", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getCurrentPosition\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"PositionCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PositionErrorCallback?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"PositionOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "successCallback", .type = .{ .id = "webref/callback/PositionCallback", .kind = .callback, .native_kind = .callback, .idl = "PositionCallback", .name = "PositionCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .id = "webref/callback/PositionErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "PositionErrorCallback", .name = "PositionErrorCallback", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/PositionOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "PositionOptions", .name = "PositionOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geolocation.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "Geolocation/operation/watchPosition/6a1e97fe1fa3eac5007d29eb", .name = "watchPosition", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"watchPosition\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":\"long\",\"arguments\":[{\"type\":\"PositionCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PositionErrorCallback?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"PositionOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .arguments = &.{ .{ .name = "successCallback", .type = .{ .id = "webref/callback/PositionCallback", .kind = .callback, .native_kind = .callback, .idl = "PositionCallback", .name = "PositionCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .id = "webref/callback/PositionErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "PositionErrorCallback", .name = "PositionErrorCallback", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/PositionOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "PositionOptions", .name = "PositionOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geolocation.idl", .source_line = 18, .structural_status = .integrated }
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
