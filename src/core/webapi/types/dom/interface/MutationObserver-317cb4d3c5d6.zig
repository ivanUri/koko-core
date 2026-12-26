// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:175
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MutationObserver",
    .name = "MutationObserver",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 175,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MutationObserver/constructor/constructor/0c9e39b1f1604b8886dfad1d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"MutationCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "callback", .type = .{ .id = "webref/callback/MutationCallback", .kind = .callback, .native_kind = .callback, .idl = "MutationCallback", .name = "MutationCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 176, .structural_status = .integrated },
        structural.Member{ .id = "MutationObserver/operation/disconnect/66d641eaabf15f9efb01e79f", .name = "disconnect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"disconnect\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 179, .structural_status = .integrated },
        structural.Member{ .id = "MutationObserver/operation/observe/415b7a394998c174bc86256f", .name = "observe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"observe\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MutationObserverInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "target", .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/MutationObserverInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MutationObserverInit", .name = "MutationObserverInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 178, .structural_status = .integrated },
        structural.Member{ .id = "MutationObserver/operation/takeRecords/ddf2608c1c5571ca569049aa", .name = "takeRecords", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"takeRecords\",\"static\":false,\"special\":[],\"type\":\"sequence<MutationRecord>\",\"returnType\":\"sequence<MutationRecord>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/MutationRecord", .kind = .interface, .native_kind = .reference, .idl = "MutationRecord", .name = "MutationRecord", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/MutationRecord", .kind = .interface, .native_kind = .reference, .idl = "MutationRecord", .name = "MutationRecord", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 180, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/MutationObserver.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
