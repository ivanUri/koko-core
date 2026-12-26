// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:68
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HandwritingStroke",
    .name = "HandwritingStroke",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 68,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HandwritingStroke/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 69, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingStroke/operation/addPoint/2bc31a4dff6de7d9b971442e", .name = "addPoint", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"addPoint\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"HandwritingPoint\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "point", .type = .{ .id = "webref/dictionary/HandwritingPoint", .kind = .dictionary, .native_kind = .dictionary, .idl = "HandwritingPoint", .name = "HandwritingPoint", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 70, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingStroke/operation/clear/7c10f7547039e4b7ef651a8b", .name = "clear", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"clear\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "HandwritingStroke/operation/getPoints/c29fee8dfa4d8513605e5df7", .name = "getPoints", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPoints\",\"static\":false,\"special\":[],\"type\":\"sequence<HandwritingPoint>\",\"returnType\":\"sequence<HandwritingPoint>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HandwritingPoint", .kind = .dictionary, .native_kind = .dictionary, .idl = "HandwritingPoint", .name = "HandwritingPoint", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/HandwritingPoint", .kind = .dictionary, .native_kind = .dictionary, .idl = "HandwritingPoint", .name = "HandwritingPoint", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 71, .structural_status = .integrated }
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
