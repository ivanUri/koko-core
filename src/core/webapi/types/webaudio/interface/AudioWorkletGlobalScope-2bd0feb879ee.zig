// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:616
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AudioWorkletGlobalScope",
    .name = "AudioWorkletGlobalScope",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 616,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "AudioWorklet" },
    .secure_context = false,
    .inheritance = "WorkletGlobalScope",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AudioWorkletGlobalScope/attribute/currentFrame/a67e2223f7e0262ec89727fc", .name = "currentFrame", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"currentFrame\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 619, .structural_status = .integrated },
        structural.Member{ .id = "AudioWorkletGlobalScope/attribute/currentTime/516ec62135ffa58573261828", .name = "currentTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"currentTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 620, .structural_status = .integrated },
        structural.Member{ .id = "AudioWorkletGlobalScope/attribute/performance/66bc7e2e13d4261fa6926ad0", .name = "performance", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"performance\",\"static\":false,\"special\":[],\"type\":\"WorkletPerformance\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WorkletPerformance", .kind = .interface, .native_kind = .reference, .idl = "WorkletPerformance", .name = "WorkletPerformance", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hr-time.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "AudioWorkletGlobalScope/attribute/port/45fd9a075ffc5ff640708d0a", .name = "port", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"port\",\"static\":false,\"special\":[],\"type\":\"MessagePort\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MessagePort", .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 623, .structural_status = .integrated },
        structural.Member{ .id = "AudioWorkletGlobalScope/attribute/renderQuantumSize/f22d6215f264d731fb40fb60", .name = "renderQuantumSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"renderQuantumSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 622, .structural_status = .integrated },
        structural.Member{ .id = "AudioWorkletGlobalScope/attribute/sampleRate/b23d0a0ad2d7e232cdb68ea5", .name = "sampleRate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sampleRate\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 621, .structural_status = .integrated },
        structural.Member{ .id = "AudioWorkletGlobalScope/operation/registerProcessor/1737766566c1c86cd6508dd7", .name = "registerProcessor", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"registerProcessor\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"AudioWorkletProcessorConstructor\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "processorCtor", .type = .{ .id = "webref/callback/AudioWorkletProcessorConstructor", .kind = .callback, .native_kind = .callback, .idl = "AudioWorkletProcessorConstructor", .name = "AudioWorkletProcessorConstructor", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 617, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
