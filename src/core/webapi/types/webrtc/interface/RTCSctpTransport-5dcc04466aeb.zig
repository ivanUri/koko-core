// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:497
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCSctpTransport",
    .name = "RTCSctpTransport",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 497,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCSctpTransport/attribute/maxChannels/138027bd13046cd4411b78c2", .name = "maxChannels", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maxChannels\",\"static\":false,\"special\":[],\"type\":\"unsigned short?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 501, .structural_status = .integrated },
        structural.Member{ .id = "RTCSctpTransport/attribute/maxMessageSize/80988f671e17a3bf32a68ea8", .name = "maxMessageSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maxMessageSize\",\"static\":false,\"special\":[],\"type\":\"unrestricted double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 500, .structural_status = .integrated },
        structural.Member{ .id = "RTCSctpTransport/attribute/onstatechange/da9e82ebc30423ab3ab3e129", .name = "onstatechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onstatechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 502, .structural_status = .integrated },
        structural.Member{ .id = "RTCSctpTransport/attribute/state/374014d2031e0a2d77d22fa1", .name = "state", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"RTCSctpTransportState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCSctpTransportState", .kind = .enum, .native_kind = .enum, .idl = "RTCSctpTransportState", .name = "RTCSctpTransportState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 499, .structural_status = .integrated },
        structural.Member{ .id = "RTCSctpTransport/attribute/transport/4dd73933fa57cfdedeb8df88", .name = "transport", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transport\",\"static\":false,\"special\":[],\"type\":\"RTCDtlsTransport\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCDtlsTransport", .kind = .interface, .native_kind = .reference, .idl = "RTCDtlsTransport", .name = "RTCDtlsTransport", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 498, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
