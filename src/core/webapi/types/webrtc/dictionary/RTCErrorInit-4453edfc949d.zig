// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:610
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCErrorInit",
    .name = "RTCErrorInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 610,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCErrorInit/dictionary-member/errorDetail/dec632060b732a96f0d72e85", .name = "errorDetail", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"errorDetail\",\"static\":false,\"special\":[],\"type\":\"RTCErrorDetailType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/RTCErrorDetailType", .kind = .enum, .native_kind = .enum, .idl = "RTCErrorDetailType", .name = "RTCErrorDetailType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 611, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCErrorInit/dictionary-member/httpRequestStatusCode/e5af63374d9ea6e464b02dc8", .name = "httpRequestStatusCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"httpRequestStatusCode\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCErrorInit/dictionary-member/receivedAlert/9bdbfd5ea834adc43e97c31d", .name = "receivedAlert", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"receivedAlert\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 614, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCErrorInit/dictionary-member/sctpCauseCode/7180eb18e9af49963d673a1d", .name = "sctpCauseCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sctpCauseCode\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 613, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCErrorInit/dictionary-member/sdpLineNumber/5bbed5b4d07ed5da9b103dc6", .name = "sdpLineNumber", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sdpLineNumber\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 612, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCErrorInit/dictionary-member/sentAlert/f2605cc9facb525e9c36adaf", .name = "sentAlert", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sentAlert\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 615, .structural_status = .integrated }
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
