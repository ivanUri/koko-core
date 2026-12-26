// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:72
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HIDInputReportEventInit",
    .name = "HIDInputReportEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 72,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HIDInputReportEventInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"DataView\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DataView", .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDInputReportEventInit/dictionary-member/device/cfc0bc052bfe1dbce7d92a91", .name = "device", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"HIDDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/HIDDevice", .kind = .interface, .native_kind = .reference, .idl = "HIDDevice", .name = "HIDDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDInputReportEventInit/dictionary-member/reportId/247b6e5d36c666fa918a3493", .name = "reportId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reportId\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 74, .structural_status = .integrated }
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
