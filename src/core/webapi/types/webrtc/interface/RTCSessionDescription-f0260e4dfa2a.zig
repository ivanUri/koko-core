// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:147
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCSessionDescription",
    .name = "RTCSessionDescription",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 147,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCSessionDescription/attribute/sdp/389368f41b8db97f16079f1d", .name = "sdp", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sdp\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 150, .structural_status = .integrated },
        structural.Member{ .id = "RTCSessionDescription/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"RTCSdpType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCSdpType", .kind = .enum, .native_kind = .enum, .idl = "RTCSdpType", .name = "RTCSdpType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 149, .structural_status = .integrated },
        structural.Member{ .id = "RTCSessionDescription/constructor/constructor/17d2b0e8858b89929e551ad4", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"RTCSessionDescriptionInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "descriptionInitDict", .type = .{ .id = "webref/dictionary/RTCSessionDescriptionInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCSessionDescriptionInit", .name = "RTCSessionDescriptionInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc.idl", .source_line = 148, .structural_status = .integrated },
        structural.Member{ .id = "RTCSessionDescription/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"RTCSessionDescriptionInit\",\"returnType\":\"RTCSessionDescriptionInit\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/RTCSessionDescriptionInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCSessionDescriptionInit", .name = "RTCSessionDescriptionInit", .nullable = false }, .return_type = .{ .id = "webref/dictionary/RTCSessionDescriptionInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCSessionDescriptionInit", .name = "RTCSessionDescriptionInit", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 151, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/webrtc/rtc_bindings.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
