// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: serial.idl:58
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SerialOptions",
    .name = "SerialOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "serial.idl",
    .source_line = 58,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SerialOptions/dictionary-member/baudRate/10bce11e8370d329993ab3e9", .name = "baudRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"baudRate\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOptions/dictionary-member/bufferSize/b8260eb1133d40b1518c18ce", .name = "bufferSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bufferSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "255", .source_file = "serial.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOptions/dictionary-member/dataBits/9ea9b2f657afb4e6165ca7ce", .name = "dataBits", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataBits\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "8", .source_file = "serial.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOptions/dictionary-member/flowControl/1856968814e76c17b347c510", .name = "flowControl", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"flowControl\",\"static\":false,\"special\":[],\"type\":\"FlowControlType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/FlowControlType", .kind = .enum, .native_kind = .enum, .idl = "FlowControlType", .name = "FlowControlType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "serial.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOptions/dictionary-member/parity/4b0daa3f7d8fe4a2115803fd", .name = "parity", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"parity\",\"static\":false,\"special\":[],\"type\":\"ParityType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ParityType", .kind = .enum, .native_kind = .enum, .idl = "ParityType", .name = "ParityType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "serial.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialOptions/dictionary-member/stopBits/6f3a87f8682f7f67155f6a26", .name = "stopBits", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stopBits\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "serial.idl", .source_line = 61, .structural_status = .integrated }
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
