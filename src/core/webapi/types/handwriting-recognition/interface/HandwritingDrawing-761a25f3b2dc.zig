// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:58
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HandwritingDrawing",
    .name = "HandwritingDrawing",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 58,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HandwritingDrawing/operation/addStroke/13d40b98aefdf7b72826dd28", .name = "addStroke", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"addStroke\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"HandwritingStroke\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "stroke", .type = .{ .id = "webref/interface/HandwritingStroke", .kind = .interface, .native_kind = .reference, .idl = "HandwritingStroke", .name = "HandwritingStroke", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingDrawing/operation/clear/7c10f7547039e4b7ef651a8b", .name = "clear", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"clear\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 61, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingDrawing/operation/getPrediction/6d9a5b6d27ab93f9dd6c8f62", .name = "getPrediction", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPrediction\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<HandwritingPrediction>>\",\"returnType\":\"Promise<sequence<HandwritingPrediction>>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingDrawing/operation/getStrokes/8a9646275e7b9d08c1217456", .name = "getStrokes", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getStrokes\",\"static\":false,\"special\":[],\"type\":\"sequence<HandwritingStroke>\",\"returnType\":\"sequence<HandwritingStroke>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/HandwritingStroke", .kind = .interface, .native_kind = .reference, .idl = "HandwritingStroke", .name = "HandwritingStroke", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/HandwritingStroke", .kind = .interface, .native_kind = .reference, .idl = "HandwritingStroke", .name = "HandwritingStroke", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingDrawing/operation/removeStroke/dc19e2073b93b7ccc58e5b35", .name = "removeStroke", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"removeStroke\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"HandwritingStroke\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "stroke", .type = .{ .id = "webref/interface/HandwritingStroke", .kind = .interface, .native_kind = .reference, .idl = "HandwritingStroke", .name = "HandwritingStroke", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 60, .structural_status = .integrated }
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
