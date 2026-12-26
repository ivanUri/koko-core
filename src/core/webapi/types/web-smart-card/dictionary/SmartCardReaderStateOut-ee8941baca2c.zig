// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:53
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardReaderStateOut",
    .name = "SmartCardReaderStateOut",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 53,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SmartCardReaderStateOut/dictionary-member/answerToReset/9f3e3f6984cfdb3212042d8e", .name = "answerToReset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"answerToReset\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateOut/dictionary-member/eventCount/12b4905811676d252585e019", .name = "eventCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"eventCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateOut/dictionary-member/eventState/96bbb2d22e6c4b2552c58e52", .name = "eventState", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"eventState\",\"static\":false,\"special\":[],\"type\":\"SmartCardReaderStateFlagsOut\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/SmartCardReaderStateFlagsOut", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardReaderStateFlagsOut", .name = "SmartCardReaderStateFlagsOut", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateOut/dictionary-member/readerName/f95d08ec96359ca59fd35876", .name = "readerName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"readerName\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 54, .structural_status = .integrated }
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
