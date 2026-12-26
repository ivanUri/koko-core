// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth-scanning.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothLEScan",
    .name = "BluetoothLEScan",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth-scanning.idl",
    .source_line = 47,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BluetoothLEScan/attribute/acceptAllAdvertisements/0ceac4ce605526f00d0efad1", .name = "acceptAllAdvertisements", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"acceptAllAdvertisements\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScan/attribute/active/60c19a99b438f9bfd9300a04", .name = "active", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"active\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScan/attribute/filters/cc0a5ff0de84b33d86b3822d", .name = "filters", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"filters\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<BluetoothLEScanFilter>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/BluetoothLEScanFilter", .kind = .interface, .native_kind = .reference, .idl = "BluetoothLEScanFilter", .name = "BluetoothLEScanFilter", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScan/attribute/keepRepeatedDevices/2f04720c9f8249e4e3ac4224", .name = "keepRepeatedDevices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"keepRepeatedDevices\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScan/operation/stop/24464ed6f9d48a8e829f6eea", .name = "stop", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"stop\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 54, .structural_status = .integrated }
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
