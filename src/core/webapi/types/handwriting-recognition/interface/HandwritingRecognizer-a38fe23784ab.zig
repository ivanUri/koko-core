// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:44
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HandwritingRecognizer",
    .name = "HandwritingRecognizer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 44,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HandwritingRecognizer/operation/finish/a6c24d83d5b1a2cf21ed2280", .name = "finish", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"finish\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingRecognizer/operation/startDrawing/67885975a4239b6802177107", .name = "startDrawing", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"startDrawing\",\"static\":false,\"special\":[],\"type\":\"HandwritingDrawing\",\"returnType\":\"HandwritingDrawing\",\"arguments\":[{\"type\":\"HandwritingHints\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HandwritingDrawing", .kind = .interface, .native_kind = .reference, .idl = "HandwritingDrawing", .name = "HandwritingDrawing", .nullable = false }, .return_type = .{ .id = "webref/interface/HandwritingDrawing", .kind = .interface, .native_kind = .reference, .idl = "HandwritingDrawing", .name = "HandwritingDrawing", .nullable = false }, .arguments = &.{ .{ .name = "hints", .type = .{ .id = "webref/dictionary/HandwritingHints", .kind = .dictionary, .native_kind = .dictionary, .idl = "HandwritingHints", .name = "HandwritingHints", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 45, .structural_status = .integrated }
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
