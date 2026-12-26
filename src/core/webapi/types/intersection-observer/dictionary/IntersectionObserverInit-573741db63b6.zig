// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: intersection-observer.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IntersectionObserverInit",
    .name = "IntersectionObserverInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "intersection-observer.idl",
    .source_line = 47,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IntersectionObserverInit/dictionary-member/delay/566a55fc0ffd3e6dd8266a5c", .name = "delay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"delay\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "intersection-observer.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverInit/dictionary-member/rootMargin/997ff526339f4d0cac54547a", .name = "rootMargin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rootMargin\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"0px\"", .source_file = "intersection-observer.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverInit/dictionary-member/scrollMargin/0db7ab54d23f84c10764a39e", .name = "scrollMargin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scrollMargin\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"0px\"", .source_file = "intersection-observer.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverInit/dictionary-member/trackVisibility/28c6e58703f03b7196438021", .name = "trackVisibility", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"trackVisibility\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "intersection-observer.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverInit/operation/anonymous/08458edbd17e483563ac0d84", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(Element or Document)?root=\",\"returnType\":\"(Element or Document)?root=\",\"arguments\":[{\"type\":\"Element or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(Element or Document)?root=", .kind = .external, .native_kind = .reference, .idl = "(Element or Document)?root=", .name = "(Element or Document)?root=", .nullable = false }, .return_type = .{ .id = "external/(Element or Document)?root=", .kind = .external, .native_kind = .reference, .idl = "(Element or Document)?root=", .name = "(Element or Document)?root=", .nullable = false }, .arguments = &.{ .{ .name = "Document", .type = .{ .id = "external/Element or", .kind = .external, .native_kind = .reference, .idl = "Element or", .name = "Element or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IntersectionObserverInit/operation/anonymous/2c31a8fa52691e4e68b2eda4", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(double or sequence<double>)threshold=\",\"returnType\":\"(double or sequence<double>)threshold=\",\"arguments\":[{\"type\":\"double or sequence<double\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(double or sequence<double>)threshold=", .kind = .external, .native_kind = .reference, .idl = "(double or sequence<double>)threshold=", .name = "(double or sequence<double>)threshold=", .nullable = false }, .return_type = .{ .id = "external/(double or sequence<double>)threshold=", .kind = .external, .native_kind = .reference, .idl = "(double or sequence<double>)threshold=", .name = "(double or sequence<double>)threshold=", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/double or sequence<double", .kind = .external, .native_kind = .reference, .idl = "double or sequence<double", .name = "double or sequence<double", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "intersection-observer.idl", .source_line = 51, .structural_status = .integrated }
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
