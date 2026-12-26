// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:166
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/HTMLOrSVGOrMathMLElement",
    .name = "HTMLOrSVGOrMathMLElement",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 166,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/HTMLOrSVGOrMathMLElement/attribute/autofocus/5141b9828b304eea2612b58f", .name = "autofocus", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"autofocus\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 170, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/HTMLOrSVGOrMathMLElement/attribute/dataset/d5b0aa3fc9c305330c9bb78b", .name = "dataset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dataset\",\"static\":false,\"special\":[],\"type\":\"DOMStringMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMStringMap", .kind = .interface, .native_kind = .reference, .idl = "DOMStringMap", .name = "DOMStringMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 167, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/HTMLOrSVGOrMathMLElement/attribute/nonce/afc627aca45bd2250f9354ac", .name = "nonce", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"nonce\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 168, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/HTMLOrSVGOrMathMLElement/attribute/tabIndex/0fdec59a6129441123f5f7b0", .name = "tabIndex", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"tabIndex\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 171, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/HTMLOrSVGOrMathMLElement/operation/blur/26d5dc843018393505f0cb26", .name = "blur", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"blur\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 173, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/HTMLOrSVGOrMathMLElement/operation/focus/f7ee761c490e47d13a554c79", .name = "focus", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"focus\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"FocusOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/FocusOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "FocusOptions", .name = "FocusOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 172, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
