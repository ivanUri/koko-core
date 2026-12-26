// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: manifest-incubations.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BeforeInstallPromptEvent",
    .name = "BeforeInstallPromptEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "manifest-incubations.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BeforeInstallPromptEvent/constructor/constructor/3159f20e381b3e0ee2906924", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"EventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/EventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "EventInit", .name = "EventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "manifest-incubations.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "BeforeInstallPromptEvent/operation/prompt/ede8e700aea04e89a4424c92", .name = "prompt", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"prompt\",\"static\":false,\"special\":[],\"type\":\"Promise<PromptResponseObject>\",\"returnType\":\"Promise<PromptResponseObject>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PromptResponseObject", .kind = .dictionary, .native_kind = .dictionary, .idl = "PromptResponseObject", .name = "PromptResponseObject", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PromptResponseObject", .kind = .dictionary, .native_kind = .dictionary, .idl = "PromptResponseObject", .name = "PromptResponseObject", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "manifest-incubations.idl", .source_line = 9, .structural_status = .integrated }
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
