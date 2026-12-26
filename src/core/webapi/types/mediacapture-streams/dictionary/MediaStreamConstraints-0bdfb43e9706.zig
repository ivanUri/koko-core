// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:207
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaStreamConstraints",
    .name = "MediaStreamConstraints",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 207,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaStreamConstraints/dictionary-member/peerIdentity/1da9070d09bbd2824dc6df07", .name = "peerIdentity", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"peerIdentity\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaStreamConstraints/dictionary-member/preferCurrentTab/409868ce7b540341f77701c1", .name = "preferCurrentTab", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"preferCurrentTab\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "prefer-current-tab.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaStreamConstraints/dictionary-member/semantics/e0795be67bb77561ce530ff1", .name = "semantics", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"semantics\",\"static\":false,\"special\":[],\"type\":\"GetUserMediaSemantics\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GetUserMediaSemantics", .kind = .enum, .native_kind = .enum, .idl = "GetUserMediaSemantics", .name = "GetUserMediaSemantics", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaStreamConstraints/operation/anonymous/c82c6f3f18c4691a8ec1160b", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(boolean or MediaTrackConstraints)video=\",\"returnType\":\"(boolean or MediaTrackConstraints)video=\",\"arguments\":[{\"type\":\"boolean or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(boolean or MediaTrackConstraints)video=", .kind = .external, .native_kind = .reference, .idl = "(boolean or MediaTrackConstraints)video=", .name = "(boolean or MediaTrackConstraints)video=", .nullable = false }, .return_type = .{ .id = "external/(boolean or MediaTrackConstraints)video=", .kind = .external, .native_kind = .reference, .idl = "(boolean or MediaTrackConstraints)video=", .name = "(boolean or MediaTrackConstraints)video=", .nullable = false }, .arguments = &.{ .{ .name = "MediaTrackConstraints", .type = .{ .id = "external/boolean or", .kind = .external, .native_kind = .reference, .idl = "boolean or", .name = "boolean or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 208, .structural_status = .integrated }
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
