// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:186
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCIceCandidateInit",
    .name = "RTCIceCandidateInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 186,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCIceCandidateInit/dictionary-member/candidate/76b9eb5a5f00fdb6cbc5818e", .name = "candidate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"candidate\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "webrtc.idl", .source_line = 187, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIceCandidateInit/dictionary-member/sdpMid/cca72242e64628152946f7b6", .name = "sdpMid", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sdpMid\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webrtc.idl", .source_line = 188, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIceCandidateInit/dictionary-member/sdpMLineIndex/1c5a6d81dd568372428fefcc", .name = "sdpMLineIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sdpMLineIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned short?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webrtc.idl", .source_line = 189, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIceCandidateInit/dictionary-member/usernameFragment/7ac24c13d4ad63d6dc5b8a30", .name = "usernameFragment", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usernameFragment\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webrtc.idl", .source_line = 190, .structural_status = .integrated }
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
