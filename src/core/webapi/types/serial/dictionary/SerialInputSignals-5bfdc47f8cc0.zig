// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: serial.idl:84
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SerialInputSignals",
    .name = "SerialInputSignals",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "serial.idl",
    .source_line = 84,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SerialInputSignals/dictionary-member/clearToSend/ed0434ed95a3763d2f940584", .name = "clearToSend", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clearToSend\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 86, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialInputSignals/dictionary-member/dataCarrierDetect/7af2806f9a6d65fb179c0de0", .name = "dataCarrierDetect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataCarrierDetect\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialInputSignals/dictionary-member/dataSetReady/52e410a3e8251db197bfe296", .name = "dataSetReady", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataSetReady\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialInputSignals/dictionary-member/ringIndicator/92f6dd65269e64ce1b488f67", .name = "ringIndicator", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ringIndicator\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 87, .structural_status = .integrated }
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
