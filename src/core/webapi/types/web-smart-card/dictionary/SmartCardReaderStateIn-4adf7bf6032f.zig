// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardReaderStateIn",
    .name = "SmartCardReaderStateIn",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 35,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SmartCardReaderStateIn/dictionary-member/currentCount/f1bca5b7482ee2969d0eb45d", .name = "currentCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"currentCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateIn/dictionary-member/currentState/41686df0ee4db6236637aa41", .name = "currentState", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"currentState\",\"static\":false,\"special\":[],\"type\":\"SmartCardReaderStateFlagsIn\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/SmartCardReaderStateFlagsIn", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardReaderStateFlagsIn", .name = "SmartCardReaderStateFlagsIn", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateIn/dictionary-member/readerName/f95d08ec96359ca59fd35876", .name = "readerName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"readerName\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 36, .structural_status = .integrated }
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
