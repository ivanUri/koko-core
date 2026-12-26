// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: resize-observer.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ResizeObserver",
    .name = "ResizeObserver",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "resize-observer.idl",
    .source_line = 15,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ResizeObserver/constructor/constructor/b9a7b08a5a4de87c945d5822", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"ResizeObserverCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "callback", .type = .{ .id = "webref/callback/ResizeObserverCallback", .kind = .callback, .native_kind = .callback, .idl = "ResizeObserverCallback", .name = "ResizeObserverCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "resize-observer.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserver/operation/disconnect/66d641eaabf15f9efb01e79f", .name = "disconnect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"disconnect\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserver/operation/observe/491e31c9750c9295593bf8c5", .name = "observe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"observe\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Element\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ResizeObserverOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "target", .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/ResizeObserverOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "ResizeObserverOptions", .name = "ResizeObserverOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "resize-observer.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserver/operation/unobserve/e51963453643e30482451e49", .name = "unobserve", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"unobserve\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Element\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "target", .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "resize-observer.idl", .source_line = 18, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/resize-observer/ResizeObserver.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
