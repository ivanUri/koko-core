// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:155
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PaymentMethodChangeEvent",
    .name = "PaymentMethodChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 155,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "PaymentRequestUpdateEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PaymentMethodChangeEvent/attribute/methodDetails/95bf5414eb4e9ed3a074b0db", .name = "methodDetails", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"methodDetails\",\"static\":false,\"special\":[],\"type\":\"object?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 158, .structural_status = .integrated },
        structural.Member{ .id = "PaymentMethodChangeEvent/attribute/methodName/5ec24a68469fc6c0d77b326f", .name = "methodName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"methodName\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 157, .structural_status = .integrated },
        structural.Member{ .id = "PaymentMethodChangeEvent/constructor/constructor/7ea6bf7d4f43b9c95210a99f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PaymentMethodChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PaymentMethodChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentMethodChangeEventInit", .name = "PaymentMethodChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "payment-request.idl", .source_line = 156, .structural_status = .integrated }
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
