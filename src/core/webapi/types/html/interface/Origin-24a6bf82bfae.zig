// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1836
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Origin",
    .name = "Origin",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1836,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Origin/attribute/opaque/29527ac5dcb5e7fbf88649c8", .name = "opaque", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"opaque\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1841, .structural_status = .integrated },
        structural.Member{ .id = "Origin/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1837, .structural_status = .integrated },
        structural.Member{ .id = "Origin/operation/from/b24c5ebda121c8625e479ded", .name = "from", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"from\",\"static\":true,\"special\":[],\"type\":\"Origin\",\"returnType\":\"Origin\",\"arguments\":[{\"type\":\"any\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Origin", .kind = .interface, .native_kind = .reference, .idl = "Origin", .name = "Origin", .nullable = false }, .return_type = .{ .id = "webref/interface/Origin", .kind = .interface, .native_kind = .reference, .idl = "Origin", .name = "Origin", .nullable = false }, .arguments = &.{ .{ .name = "value", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1839, .structural_status = .integrated },
        structural.Member{ .id = "Origin/operation/isSameOrigin/be44c959a72ddefe929ddbc5", .name = "isSameOrigin", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isSameOrigin\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"Origin\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "other", .type = .{ .id = "webref/interface/Origin", .kind = .interface, .native_kind = .reference, .idl = "Origin", .name = "Origin", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1843, .structural_status = .integrated },
        structural.Member{ .id = "Origin/operation/isSameSite/2aa2aee68e5999817d2d33c1", .name = "isSameSite", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isSameSite\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"Origin\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "other", .type = .{ .id = "webref/interface/Origin", .kind = .interface, .native_kind = .reference, .idl = "Origin", .name = "Origin", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1844, .structural_status = .integrated }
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
