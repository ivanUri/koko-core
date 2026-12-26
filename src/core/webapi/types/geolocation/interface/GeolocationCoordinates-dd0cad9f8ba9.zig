// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation.idl:49
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GeolocationCoordinates",
    .name = "GeolocationCoordinates",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "geolocation.idl",
    .source_line = 49,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GeolocationCoordinates/attribute/accuracy/5d087dcda7262ce8de3b73c0", .name = "accuracy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"accuracy\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/attribute/altitude/fd80a3beebdfefc420ec90f9", .name = "altitude", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"altitude\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/attribute/altitudeAccuracy/bb25953df9cd8c160a7b2dbf", .name = "altitudeAccuracy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"altitudeAccuracy\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/attribute/heading/6428724f19960892c2ed35dc", .name = "heading", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"heading\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/attribute/latitude/54d08db0b524dd38851134d6", .name = "latitude", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"latitude\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/attribute/longitude/fd5c233a1e841966ecaf085a", .name = "longitude", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"longitude\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/attribute/speed/8699fa78938fa9f7e7033a89", .name = "speed", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"speed\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "GeolocationCoordinates/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "geolocation.idl", .source_line = 57, .structural_status = .integrated }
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
