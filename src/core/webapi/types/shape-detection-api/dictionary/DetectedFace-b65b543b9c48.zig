// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: shape-detection-api.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DetectedFace",
    .name = "DetectedFace",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "shape-detection-api.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DetectedFace/dictionary-member/boundingBox/af2b80ddb2b2d7beac30ec02", .name = "boundingBox", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"boundingBox\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DetectedFace/dictionary-member/landmarks/636527babd689b0a26cd7705", .name = "landmarks", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"landmarks\",\"static\":false,\"special\":[],\"type\":\"sequence<Landmark>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .id = "webref/dictionary/Landmark", .kind = .dictionary, .native_kind = .dictionary, .idl = "Landmark", .name = "Landmark", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 20, .structural_status = .integrated }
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
