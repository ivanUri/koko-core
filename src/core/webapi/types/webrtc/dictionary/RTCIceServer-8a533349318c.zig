// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCIceServer",
    .name = "RTCIceServer",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 15,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCIceServer/dictionary-member/credential/be752a964c88acff1d6c890f", .name = "credential", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"credential\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIceServer/dictionary-member/username/f3e41076b79872eb8d05c595", .name = "username", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"username\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIceServer/operation/required/7233c6ee7e259ea0034ec43e", .name = "required", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"required\",\"static\":false,\"special\":[],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"USVString or sequence<USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/USVString or sequence<USVString", .kind = .external, .native_kind = .reference, .idl = "USVString or sequence<USVString", .name = "USVString or sequence<USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc.idl", .source_line = 16, .structural_status = .integrated }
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
