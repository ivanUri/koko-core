// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-view-transitions.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ViewTransition",
    .name = "ViewTransition",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-view-transitions.idl",
    .source_line = 28,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ViewTransition/attribute/finished/2176e043a71c6d2d0e25fb2c", .name = "finished", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"finished\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "ViewTransition/attribute/ready/6a50377e1cd286d53db47811", .name = "ready", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ready\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "ViewTransition/attribute/transitionRoot/2622f2e55a6ce2c28c277da9", .name = "transitionRoot", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transitionRoot\",\"static\":false,\"special\":[],\"type\":\"Element\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "ViewTransition/attribute/types/6d78f876851c034c4f87303f", .name = "types", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"types\",\"static\":false,\"special\":[],\"type\":\"ViewTransitionTypeSet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ViewTransitionTypeSet", .kind = .interface, .native_kind = .reference, .idl = "ViewTransitionTypeSet", .name = "ViewTransitionTypeSet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "ViewTransition/attribute/updateCallbackDone/eef55f2410a7bb86483d6a83", .name = "updateCallbackDone", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"updateCallbackDone\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "ViewTransition/operation/skipTransition/c9ea23c63dca5a7a456b0314", .name = "skipTransition", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"skipTransition\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "ViewTransition/operation/waitUntil/999d610c72cf5e60c75dea55", .name = "waitUntil", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"waitUntil\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Promise<any>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "promise", .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-view-transitions.idl", .source_line = 35, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/ViewTransition.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
