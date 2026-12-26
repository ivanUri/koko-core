// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:192
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DeviceChangeEvent",
    .name = "DeviceChangeEvent",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 192,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DeviceChangeEvent/attribute/devices/d5a513564f89ebbab83e8abe", .name = "devices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"devices\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<MediaDeviceInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaDeviceInfo", .kind = .interface, .native_kind = .reference, .idl = "MediaDeviceInfo", .name = "MediaDeviceInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 194, .structural_status = .integrated },
        structural.Member{ .id = "DeviceChangeEvent/attribute/userInsertedDevices/ca79acadb730d9f9ed1da130", .name = "userInsertedDevices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"userInsertedDevices\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<MediaDeviceInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaDeviceInfo", .kind = .interface, .native_kind = .reference, .idl = "MediaDeviceInfo", .name = "MediaDeviceInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 195, .structural_status = .integrated },
        structural.Member{ .id = "DeviceChangeEvent/constructor/constructor/71c6097a771a42591e565147", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DeviceChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/DeviceChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DeviceChangeEventInit", .name = "DeviceChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 193, .structural_status = .integrated }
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
