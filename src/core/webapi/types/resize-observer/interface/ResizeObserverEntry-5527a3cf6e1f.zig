// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: resize-observer.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ResizeObserverEntry",
    .name = "ResizeObserverEntry",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "resize-observer.idl",
    .source_line = 25,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ResizeObserverEntry/attribute/borderBoxSize/f0b7a129957a001f738db49c", .name = "borderBoxSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"borderBoxSize\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<ResizeObserverSize>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/ResizeObserverSize", .kind = .interface, .native_kind = .reference, .idl = "ResizeObserverSize", .name = "ResizeObserverSize", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserverEntry/attribute/contentBoxSize/6a893426eb489ee7cf6e1d3e", .name = "contentBoxSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"contentBoxSize\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<ResizeObserverSize>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/ResizeObserverSize", .kind = .interface, .native_kind = .reference, .idl = "ResizeObserverSize", .name = "ResizeObserverSize", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserverEntry/attribute/contentRect/14228bdd57f09cb4bb0bbfc0", .name = "contentRect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"contentRect\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserverEntry/attribute/devicePixelContentBoxSize/2544e24094f5bce9bb105577", .name = "devicePixelContentBoxSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"devicePixelContentBoxSize\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<ResizeObserverSize>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/ResizeObserverSize", .kind = .interface, .native_kind = .reference, .idl = "ResizeObserverSize", .name = "ResizeObserverSize", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserverEntry/attribute/target/3aac9f37fcfd37eccb352d71", .name = "target", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"target\",\"static\":false,\"special\":[],\"type\":\"Element\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 26, .structural_status = .integrated }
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
