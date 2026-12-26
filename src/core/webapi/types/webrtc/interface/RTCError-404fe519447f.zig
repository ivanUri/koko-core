// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:601
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCError",
    .name = "RTCError",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 601,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "DOMException",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCError/attribute/errorDetail/fb91bee66ef9ac53be77a681", .name = "errorDetail", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"errorDetail\",\"static\":false,\"special\":[],\"type\":\"RTCErrorDetailType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCErrorDetailType", .kind = .enum, .native_kind = .enum, .idl = "RTCErrorDetailType", .name = "RTCErrorDetailType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 603, .structural_status = .integrated },
        structural.Member{ .id = "RTCError/attribute/httpRequestStatusCode/f933b62a5b6587608b44ecd8", .name = "httpRequestStatusCode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"httpRequestStatusCode\",\"static\":false,\"special\":[],\"type\":\"long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 68, .structural_status = .integrated },
        structural.Member{ .id = "RTCError/attribute/receivedAlert/9d488729b1aec69250f64071", .name = "receivedAlert", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"receivedAlert\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 606, .structural_status = .integrated },
        structural.Member{ .id = "RTCError/attribute/sctpCauseCode/5dd7701e0092cb6bd65fda5e", .name = "sctpCauseCode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sctpCauseCode\",\"static\":false,\"special\":[],\"type\":\"long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 605, .structural_status = .integrated },
        structural.Member{ .id = "RTCError/attribute/sdpLineNumber/c21849f254691b73065ae8e4", .name = "sdpLineNumber", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sdpLineNumber\",\"static\":false,\"special\":[],\"type\":\"long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 604, .structural_status = .integrated },
        structural.Member{ .id = "RTCError/attribute/sentAlert/0bb55cd099a0d0f1023c8a4e", .name = "sentAlert", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sentAlert\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 607, .structural_status = .integrated },
        structural.Member{ .id = "RTCError/constructor/constructor/75fb2ab30c0b11569e7d641b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"RTCErrorInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/RTCErrorInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCErrorInit", .name = "RTCErrorInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "message", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc.idl", .source_line = 602, .structural_status = .integrated }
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
