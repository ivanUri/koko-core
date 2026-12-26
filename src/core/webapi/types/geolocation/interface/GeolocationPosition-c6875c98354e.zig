// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation.idl:42
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GeolocationPosition",
    .name = "GeolocationPosition",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "geolocation.idl",
    .source_line = 42,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GeolocationPosition/attribute/coords/dc2a5b6d0f17c35cfd5af3ea", .name = "coords", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"coords\",\"static\":false,\"special\":[],\"type\":\"GeolocationCoordinates\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GeolocationCoordinates", .kind = .interface, .native_kind = .reference, .idl = "GeolocationCoordinates", .name = "GeolocationCoordinates", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationPosition/attribute/timestamp/3a26df764563b94153a585e0", .name = "timestamp", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"EpochTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EpochTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "EpochTimeStamp", .name = "EpochTimeStamp", .nullable = false, .target = &.{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationPosition/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 45, .structural_status = .integrated }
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
