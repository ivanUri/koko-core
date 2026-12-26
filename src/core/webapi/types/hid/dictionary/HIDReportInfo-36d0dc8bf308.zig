// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:88
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HIDReportInfo",
    .name = "HIDReportInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 88,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HIDReportInfo/dictionary-member/items/90ca204c0ef23dec976beb0e", .name = "items", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"items\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDReportItem>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDReportItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDReportItem", .name = "HIDReportItem", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDReportInfo/dictionary-member/reportId/247b6e5d36c666fa918a3493", .name = "reportId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reportId\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 89, .structural_status = .integrated }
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
