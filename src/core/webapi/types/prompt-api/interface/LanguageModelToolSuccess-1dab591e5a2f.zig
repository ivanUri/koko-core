// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:187
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LanguageModelToolSuccess",
    .name = "LanguageModelToolSuccess",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 187,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "LanguageModelToolSuccess/attribute/callId/067b22e550faa000eee72fb8", .name = "callId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"callId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 189, .structural_status = .integrated },
        .{ .id = "LanguageModelToolSuccess/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 190, .structural_status = .integrated },
        .{ .id = "LanguageModelToolSuccess/attribute/result/5bcc6134da43f4d9874a2c73", .name = "result", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"result\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<LanguageModelToolResultContent>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelToolResultContent", .name = "LanguageModelToolResultContent", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 191, .structural_status = .integrated },
        .{ .id = "LanguageModelToolSuccess/constructor/constructor/cc35e8733b28856b2425e26f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"LanguageModelToolSuccessInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "LanguageModelToolSuccessInit", .name = "LanguageModelToolSuccessInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "prompt-api.idl", .source_line = 188, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
