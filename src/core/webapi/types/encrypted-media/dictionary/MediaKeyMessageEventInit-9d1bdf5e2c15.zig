// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaKeyMessageEventInit",
    .name = "MediaKeyMessageEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 110,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/MediaKeyMessageEventInit/dictionary-member/message/319505ab241b27cf281b6f52", .name = "message", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 112, .structural_status = .integrated },
        .{ .id = "dictionary/MediaKeyMessageEventInit/dictionary-member/messageType/78707e6c9ab26eb2fbcdef87", .name = "messageType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"messageType\",\"static\":false,\"special\":[],\"type\":\"MediaKeyMessageType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "MediaKeyMessageType", .name = "MediaKeyMessageType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 111, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
