// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: proximity.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ProximitySensor",
    .name = "ProximitySensor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "proximity.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Sensor",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ProximitySensor/attribute/distance/7d06207ba59676449d444079", .name = "distance", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"distance\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proximity.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "ProximitySensor/attribute/max/b4bf1c6c957f659ddd130193", .name = "max", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"max\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proximity.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "ProximitySensor/attribute/near/c2331d60a208b51e8466cc88", .name = "near", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"near\",\"static\":false,\"special\":[],\"type\":\"boolean?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proximity.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "ProximitySensor/constructor/constructor/a0946ddeb5963d264ede9475", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"SensorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "sensorOptions", .type = .{ .id = "webref/dictionary/SensorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SensorOptions", .name = "SensorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "proximity.idl", .source_line = 8, .structural_status = .integrated }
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
