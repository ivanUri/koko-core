// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:78
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HIDCollectionInfo",
    .name = "HIDCollectionInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 78,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/children/66e09b6fc70a9eb51bb81dff", .name = "children", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"children\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDCollectionInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDCollectionInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDCollectionInfo", .name = "HIDCollectionInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/featureReports/1af1ed2b382bf2dd03c3c122", .name = "featureReports", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"featureReports\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDReportInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDReportInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDReportInfo", .name = "HIDReportInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/inputReports/18333a6aa58856345c4f8476", .name = "inputReports", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputReports\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDReportInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDReportInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDReportInfo", .name = "HIDReportInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/outputReports/fcfc0e06e741a87a2b277fe0", .name = "outputReports", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputReports\",\"static\":false,\"special\":[],\"type\":\"sequence<HIDReportInfo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HIDReportInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDReportInfo", .name = "HIDReportInfo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/usage/7d441eb4e981ff1b915c2dcc", .name = "usage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usage\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 80, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDCollectionInfo/dictionary-member/usagePage/49678abc4f53f14a12fa6fc1", .name = "usagePage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usagePage\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 79, .structural_status = .integrated }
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
