// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BluetoothServiceDataFilterInit",
    .name = "BluetoothServiceDataFilterInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 15,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "BluetoothDataFilterInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/BluetoothServiceDataFilterInit/dictionary-member/service/de45928d5d17fbc998ea2e8f", .name = "service", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"service\",\"static\":false,\"special\":[],\"type\":\"BluetoothServiceUUID\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/BluetoothServiceUUID", .kind = .typedef, .native_kind = .typedef, .idl = "BluetoothServiceUUID", .name = "BluetoothServiceUUID", .nullable = false, .target = &.{ .id = "union/2dd3d9299e76880a382d9d55", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 16, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
