// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: intersection-observer.idl:36
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IntersectionObserverEntryInit",
    .name = "IntersectionObserverEntryInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "intersection-observer.idl",
    .source_line = 36,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/boundingClientRect/3303b71cb47fb2c606c56ecb", .name = "boundingClientRect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"boundingClientRect\",\"static\":false,\"special\":[],\"type\":\"DOMRectInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/intersectionRatio/94942c83793e4ea34108a704", .name = "intersectionRatio", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"intersectionRatio\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/intersectionRect/ac8dcc7235852333b7f0cbbe", .name = "intersectionRect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"intersectionRect\",\"static\":false,\"special\":[],\"type\":\"DOMRectInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/isIntersecting/ab5ff9e457ef643ed4216375", .name = "isIntersecting", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"isIntersecting\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/isVisible/402549bf6e09c7acf4356081", .name = "isVisible", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"isVisible\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/rootBounds/9e00d432160c550778325146", .name = "rootBounds", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rootBounds\",\"static\":false,\"special\":[],\"type\":\"DOMRectInit?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/target/708303dcdf04693f66d1765a", .name = "target", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"target\",\"static\":false,\"special\":[],\"type\":\"Element\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverEntryInit/dictionary-member/time/630d8ecc18ef0cf61f1796eb", .name = "time", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"time\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 37, .structural_status = .integrated }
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
