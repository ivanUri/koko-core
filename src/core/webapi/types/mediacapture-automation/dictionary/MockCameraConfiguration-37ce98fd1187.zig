// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-automation.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MockCameraConfiguration",
    .name = "MockCameraConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediacapture-automation.idl",
    .source_line = 22,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MockCaptureDeviceConfiguration",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MockCameraConfiguration/dictionary-member/defaultFrameRate/994342a8d6028d9c063d4e60", .name = "defaultFrameRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"defaultFrameRate\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "30", .source_file = "mediacapture-automation.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MockCameraConfiguration/dictionary-member/facingMode/9703c3da9bd37c7e414552d0", .name = "facingMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"facingMode\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"user\"", .source_file = "mediacapture-automation.idl", .source_line = 24, .structural_status = .integrated }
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
