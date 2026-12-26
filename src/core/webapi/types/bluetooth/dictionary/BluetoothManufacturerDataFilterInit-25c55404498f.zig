// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BluetoothManufacturerDataFilterInit",
    .name = "BluetoothManufacturerDataFilterInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "BluetoothDataFilterInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/BluetoothManufacturerDataFilterInit/dictionary-member/companyIdentifier/458e075cbce05c4d9d840d40", .name = "companyIdentifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"companyIdentifier\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned short", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned short", .name = "[EnforceRange]unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 12, .structural_status = .integrated }},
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
