// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-extensions.idl:45
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCIceCandidatePairEvent",
    .name = "RTCIceCandidatePairEvent",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-extensions.idl",
    .source_line = 45,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCIceCandidatePairEvent/attribute/candidatePair/2aea5b480ee0d7596ea98382", .name = "candidatePair", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"candidatePair\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidatePair\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCIceCandidatePair", .kind = .interface, .native_kind = .reference, .idl = "RTCIceCandidatePair", .name = "RTCIceCandidatePair", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-extensions.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "RTCIceCandidatePairEvent/constructor/constructor/fe9b2d6ba57099c6342338e0", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCIceCandidatePairEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/RTCIceCandidatePairEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCIceCandidatePairEventInit", .name = "RTCIceCandidatePairEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-extensions.idl", .source_line = 46, .structural_status = .integrated }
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
