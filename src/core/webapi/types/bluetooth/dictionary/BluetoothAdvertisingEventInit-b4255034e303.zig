// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:132
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BluetoothAdvertisingEventInit",
    .name = "BluetoothAdvertisingEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 132,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/appearance/9cc308ff9c6766fd91085d73", .name = "appearance", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"appearance\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 136, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/device/cfc0bc052bfe1dbce7d92a91", .name = "device", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"BluetoothDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/BluetoothDevice", .kind = .interface, .native_kind = .reference, .idl = "BluetoothDevice", .name = "BluetoothDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 133, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/manufacturerData/4a300ec6d336844391ead84b", .name = "manufacturerData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"manufacturerData\",\"static\":false,\"special\":[],\"type\":\"BluetoothManufacturerDataMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BluetoothManufacturerDataMap", .kind = .interface, .native_kind = .reference, .idl = "BluetoothManufacturerDataMap", .name = "BluetoothManufacturerDataMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 135, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/rssi/be400a7fd37e574d1aae8887", .name = "rssi", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rssi\",\"static\":false,\"special\":[],\"type\":\"byte\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/byte", .kind = .builtin, .native_kind = .i8, .idl = "byte", .name = "byte", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 138, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/serviceData/c9f98c6e4766f738ed2e6483", .name = "serviceData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"serviceData\",\"static\":false,\"special\":[],\"type\":\"BluetoothServiceDataMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BluetoothServiceDataMap", .kind = .interface, .native_kind = .reference, .idl = "BluetoothServiceDataMap", .name = "BluetoothServiceDataMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 140, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/dictionary-member/txPower/5fe5ea9e15a883a5257c595e", .name = "txPower", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"txPower\",\"static\":false,\"special\":[],\"type\":\"byte\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/byte", .kind = .builtin, .native_kind = .i8, .idl = "byte", .name = "byte", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 137, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothAdvertisingEventInit/unknown/uuids/24d47925775f691ce8a8ceac", .name = "uuids", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"uuids\",\"static\":false,\"special\":[],\"type\":\"sequence<(DOMString or unsigned long)>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "union/6a707b4fedebb9a7bbea6dad", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 134, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
