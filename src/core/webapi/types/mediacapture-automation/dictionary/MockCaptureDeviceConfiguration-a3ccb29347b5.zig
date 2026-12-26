// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-automation.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MockCaptureDeviceConfiguration",
    .name = "MockCaptureDeviceConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediacapture-automation.idl",
    .source_line = 16,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MockCaptureDeviceConfiguration/dictionary-member/deviceId/183a7675bf0dccf13589381a", .name = "deviceId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deviceId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-automation.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MockCaptureDeviceConfiguration/dictionary-member/groupId/0c5774df56065fa79a844387", .name = "groupId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"groupId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-automation.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MockCaptureDeviceConfiguration/dictionary-member/label/ec85d14b68facc9a28c040f2", .name = "label", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-automation.idl", .source_line = 17, .structural_status = .integrated }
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
