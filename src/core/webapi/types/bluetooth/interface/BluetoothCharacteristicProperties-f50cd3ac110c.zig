// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:193
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothCharacteristicProperties",
    .name = "BluetoothCharacteristicProperties",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 193,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/authenticatedSignedWrites/63fcce088bdb0756f36d73b7", .name = "authenticatedSignedWrites", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"authenticatedSignedWrites\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 200, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/broadcast/6cbb48144251ac440c984971", .name = "broadcast", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"broadcast\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 194, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/indicate/70e4db8f60693d45cd28ac30", .name = "indicate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"indicate\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 199, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/notify/094b3a3372acac4949bb6547", .name = "notify", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"notify\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 198, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/read/c8493176933be997eecc0acf", .name = "read", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"read\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 195, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/reliableWrite/647381cac1b06faa685093d3", .name = "reliableWrite", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reliableWrite\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 201, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/writableAuxiliaries/af53771757d5f065769586b0", .name = "writableAuxiliaries", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"writableAuxiliaries\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 202, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/write/69cf5a61acc208284e9bde10", .name = "write", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"write\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 197, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothCharacteristicProperties/attribute/writeWithoutResponse/04538641860af2d9bcaead18", .name = "writeWithoutResponse", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"writeWithoutResponse\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 196, .structural_status = .integrated }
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
