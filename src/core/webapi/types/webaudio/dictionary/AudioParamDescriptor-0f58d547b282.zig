// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:659
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioParamDescriptor",
    .name = "AudioParamDescriptor",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 659,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioParamDescriptor/dictionary-member/automationRate/4d86586d8f6ba9fbd0813b97", .name = "automationRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"automationRate\",\"static\":false,\"special\":[],\"type\":\"AutomationRate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AutomationRate", .kind = .enum, .native_kind = .enum, .idl = "AutomationRate", .name = "AutomationRate", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"a-rate\"", .source_file = "webaudio.idl", .source_line = 664, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioParamDescriptor/dictionary-member/defaultValue/6f304608c9b4f98127eb6636", .name = "defaultValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"defaultValue\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 661, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioParamDescriptor/dictionary-member/maxValue/eeb0e9d6bcb2f0a35d5c11c6", .name = "maxValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxValue\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "3.4028235e38", .source_file = "webaudio.idl", .source_line = 663, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioParamDescriptor/dictionary-member/minValue/3b1811a7c7c1720ebf5542ee", .name = "minValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"minValue\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-3.4028235e38", .source_file = "webaudio.idl", .source_line = 662, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioParamDescriptor/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 660, .structural_status = .integrated }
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
