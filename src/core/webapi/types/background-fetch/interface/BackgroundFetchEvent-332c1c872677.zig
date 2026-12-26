// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: background-fetch.idl:76
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BackgroundFetchEvent",
    .name = "BackgroundFetchEvent",
    .kind = .interface,
    .specification = "FETCH",
    .source_file = "background-fetch.idl",
    .source_line = 76,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "ExtendableEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BackgroundFetchEvent/attribute/registration/c30e536c1ce162ea8ef82c79", .name = "registration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"registration\",\"static\":false,\"special\":[],\"type\":\"BackgroundFetchRegistration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BackgroundFetchRegistration", .kind = .interface, .native_kind = .reference, .idl = "BackgroundFetchRegistration", .name = "BackgroundFetchRegistration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "background-fetch.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "BackgroundFetchEvent/constructor/constructor/1530b4a240f74beaf8544cbf", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"BackgroundFetchEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "init", .type = .{ .id = "webref/dictionary/BackgroundFetchEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BackgroundFetchEventInit", .name = "BackgroundFetchEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "background-fetch.idl", .source_line = 77, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
