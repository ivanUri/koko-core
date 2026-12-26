// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-nfc.idl:65
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NDEFReadingEventInit",
    .name = "NDEFReadingEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-nfc.idl",
    .source_line = 65,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/NDEFReadingEventInit/dictionary-member/message/319505ab241b27cf281b6f52", .name = "message", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"NDEFMessageInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/NDEFMessageInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "NDEFMessageInit", .name = "NDEFMessageInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-nfc.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NDEFReadingEventInit/dictionary-member/serialNumber/91cfd81779687092b35d02d7", .name = "serialNumber", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"serialNumber\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "web-nfc.idl", .source_line = 66, .structural_status = .integrated }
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
