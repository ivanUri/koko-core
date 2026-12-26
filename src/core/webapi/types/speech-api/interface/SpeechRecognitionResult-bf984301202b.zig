// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: speech-api.idl:93
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SpeechRecognitionResult",
    .name = "SpeechRecognitionResult",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "speech-api.idl",
    .source_line = 93,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SpeechRecognitionResult/attribute/isFinal/a4c96c759323985a165cc90a", .name = "isFinal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isFinal\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "SpeechRecognitionResult/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "SpeechRecognitionResult/attribute/speechEndTime/019c6c54a26c93d7ab39f165", .name = "speechEndTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"speechEndTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 98, .structural_status = .integrated },
        structural.Member{ .id = "SpeechRecognitionResult/attribute/speechStartTime/a726bb006fe4dcb638e2ec05", .name = "speechStartTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"speechStartTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "speech-api.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "SpeechRecognitionResult/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"SpeechRecognitionAlternative?\",\"returnType\":\"SpeechRecognitionAlternative?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SpeechRecognitionAlternative", .kind = .interface, .native_kind = .reference, .idl = "SpeechRecognitionAlternative", .name = "SpeechRecognitionAlternative", .nullable = true }, .return_type = .{ .id = "webref/interface/SpeechRecognitionAlternative", .kind = .interface, .native_kind = .reference, .idl = "SpeechRecognitionAlternative", .name = "SpeechRecognitionAlternative", .nullable = true }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "speech-api.idl", .source_line = 95, .structural_status = .integrated }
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
