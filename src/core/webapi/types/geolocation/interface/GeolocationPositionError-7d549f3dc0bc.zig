// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation.idl:61
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GeolocationPositionError",
    .name = "GeolocationPositionError",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "geolocation.idl",
    .source_line = 61,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GeolocationPositionError/attribute/code/df43a45b85367a1117c5b44b", .name = "code", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 65, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationPositionError/attribute/message/290bfd568940aaee391a01cf", .name = "message", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 66, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationPositionError/constant/PERMISSION_DENIED/014c322c70233240382be238", .name = "PERMISSION_DENIED", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"PERMISSION_DENIED\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationPositionError/constant/POSITION_UNAVAILABLE/33ecf4626d37797b13542e19", .name = "POSITION_UNAVAILABLE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"POSITION_UNAVAILABLE\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationPositionError/constant/TIMEOUT/c24a155c9d61bda37777da64", .name = "TIMEOUT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TIMEOUT\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 64, .structural_status = .integrated }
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
