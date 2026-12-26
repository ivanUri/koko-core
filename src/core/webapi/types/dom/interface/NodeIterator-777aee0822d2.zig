// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:549
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NodeIterator",
    .name = "NodeIterator",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 549,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NodeIterator/attribute/filter/6afef76fb8fe4f9ada71adc6", .name = "filter", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"filter\",\"static\":false,\"special\":[],\"type\":\"NodeFilter?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/callback-interface/NodeFilter", .kind = .callback_interface, .native_kind = .callback, .idl = "NodeFilter", .name = "NodeFilter", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 554, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/attribute/pointerBeforeReferenceNode/3f8224380316ca1da82a342d", .name = "pointerBeforeReferenceNode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointerBeforeReferenceNode\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 552, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/attribute/referenceNode/c6b939d229aefca2700d6e0f", .name = "referenceNode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"referenceNode\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 551, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/attribute/root/711e8d5221f43615c7fae74f", .name = "root", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"root\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 550, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/attribute/whatToShow/0536b45f0fdfcc723c167b10", .name = "whatToShow", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"whatToShow\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 553, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/operation/detach/a1a5020a5b78f61a2805a148", .name = "detach", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"detach\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 559, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/operation/nextNode/af3a449291e98fc3b3bf7740", .name = "nextNode", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"nextNode\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":\"Node?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .id = "webref/typedef/Node", .kind = .typedef, .native_kind = .typedef, .idl = "Node", .name = "Node", .nullable = true, .target = &.{ .id = "external/dom : : Node", .kind = .external, .native_kind = .reference, .idl = "dom : : Node", .name = "dom : : Node", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 556, .structural_status = .integrated },
        structural.Member{ .id = "NodeIterator/operation/previousNode/94ec216dad630e69fae93e4a", .name = "previousNode", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"previousNode\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":\"Node?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .id = "webref/typedef/Node", .kind = .typedef, .native_kind = .typedef, .idl = "Node", .name = "Node", .nullable = true, .target = &.{ .id = "external/dom : : Node", .kind = .external, .native_kind = .reference, .idl = "dom : : Node", .name = "dom : : Node", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 557, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/DOMNodeIterator.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
