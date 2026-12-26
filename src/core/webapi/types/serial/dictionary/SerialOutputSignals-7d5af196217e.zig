// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: serial.idl:78
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SerialOutputSignals",
    .name = "SerialOutputSignals",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "serial.idl",
    .source_line = 78,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SerialOutputSignals/dictionary-member/break/3dd0139f2aea72115a26c17f", .name = "break", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"break\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOutputSignals/dictionary-member/dataTerminalReady/68375727af5fad8c7cc09064", .name = "dataTerminalReady", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataTerminalReady\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 79, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOutputSignals/dictionary-member/requestToSend/b4929b06d85831f7caf7ee4b", .name = "requestToSend", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestToSend\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 80, .structural_status = .integrated }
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
